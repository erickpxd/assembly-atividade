import re
import sys

IDENT = r"[A-Za-z_][A-Za-z_0-9]*"
TOKEN = re.compile(IDENT + r"|[0-9]+|[=;()+*{}>-]|\s+|.")
KEYWORDS = {"var", "while"}
INSTRUCTIONS = {"+": "add", "-": "sub", "*": "imul"}


def lex(source):
    tokens = []
    for match in TOKEN.finditer(source):
        token = match.group()
        if token.isspace():
            continue
        if not (re.fullmatch(IDENT, token) or token[0] in "0123456789"
                or token in "=;()+*{}>-"):
            raise ValueError(f"unexpected character {token!r}")
        tokens.append(token)
    return tokens + [""]  # End of input


class Compiler:
    def __init__(self, source):
        self.tokens = lex(source)
        self.pos = 0
        self.slots = {}
        self.code = []
        self.loop_count = 0

    def peek(self):
        return self.tokens[self.pos]

    def take(self, expected=None):
        token = self.peek()
        if not token or (expected is not None and token != expected):
            raise ValueError(f"expected {expected or 'token'}, got {token!r}")
        self.pos += 1
        return token

    def name(self):
        token = self.take()
        if not re.fullmatch(IDENT, token) or token in KEYWORDS:
            raise ValueError(f"expected identifier, got {token!r}")
        return token

    def slot(self, name):
        if name not in self.slots:
            raise ValueError(f"undeclared variable {name!r}")
        return self.slots[name]

    def emit(self, *lines):
        self.code.extend(lines)

    def factor(self):
        token = self.peek()
        if token == "(":
            self.take("(")
            self.expr()
            self.take(")")
        elif token.isdigit():
            digits = self.take().lstrip("0") or "0"
            if len(digits) > 10 or int(digits) > 2147483647:
                raise ValueError("integer literal out of range")
            self.emit(f"    mov eax, {int(digits)}")
        else:
            slot = self.slot(self.name())
            self.emit(f"    mov eax, DWORD PTR [rip + {slot}]")

    def binary(self, operand, operators):
        operand()
        while self.peek() in operators:
            instruction = INSTRUCTIONS[self.take()]
            self.emit("    push rax")
            operand()
            self.emit("    mov ecx, eax", "    pop rax",
                      f"    {instruction} eax, ecx")

    def term(self):
        self.binary(self.factor, ("*",))

    def expr(self):
        self.binary(self.term, ("+", "-"))

    def declaration(self):
        self.take("var")
        name = self.name()
        if name in self.slots:
            raise ValueError(f"duplicate declaration {name!r}")
        self.take("=")
        self.expr()
        self.take(";")
        slot = f"v{len(self.slots)}"
        self.slots[name] = slot
        self.emit(f"    mov DWORD PTR [rip + {slot}], eax")

    def statement(self):
        if self.peek() != "while":
            slot = self.slot(self.name())
            self.take("=")
            self.expr()
            self.take(";")
            self.emit(f"    mov DWORD PTR [rip + {slot}], eax")
            return

        self.take("while")
        loop = self.loop_count
        self.loop_count += 1
        self.emit(f".Ltest{loop}:")
        self.take("(")
        self.expr()
        self.take(">")
        self.emit("    push rax")
        self.expr()
        self.take(")")
        self.emit("    mov ecx, eax", "    pop rax", "    cmp eax, ecx",
                  f"    jle .Ldone{loop}")
        self.take("{")
        while self.peek() != "}":
            self.statement()
        self.take("}")
        self.emit(f"    jmp .Ltest{loop}", f".Ldone{loop}:")

    def compile(self):
        self.declaration()
        while self.peek() == "var":
            self.declaration()
        while self.peek():
            self.statement()

        data = [".intel_syntax noprefix", ".data", ".balign 4"]
        data.extend(f"{slot}: .long 0" for slot in self.slots.values())
        last = f"v{len(self.slots) - 1}"
        return "\n".join([
            *data, ".text", ".globl main", "main:", *self.code,
            f"    mov eax, DWORD PTR [rip + {last}]", "    ret",
            '.section .note.GNU-stack,"",@progbits',
        ])


if __name__ == "__main__":
    try:
        print(Compiler(sys.stdin.read()).compile())
    except ValueError as error:
        sys.exit(f"Compilation error: {error}")
