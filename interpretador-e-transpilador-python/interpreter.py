"""Read and evaluate arithmetic expressions without using Python eval."""

import argparse


def tokenize(expression):
    """Collect integer literals and single-character symbols, skipping whitespace."""
    tokens = []
    index = 0
    while index < len(expression):
        character = expression[index]
        if character.isspace():
            index += 1
        elif "0" <= character <= "9":
            start = index
            while index < len(expression) and "0" <= expression[index] <= "9":
                index += 1
            tokens.append(expression[start:index])
        elif character in "+-*/()":
            tokens.append(character)
            index += 1
        else:
            raise ValueError(f"Unexpected character {character!r} at column {index + 1}")
    return tokens


class Evaluator:
    """Consume tokens using one parsing method per precedence level."""

    def __init__(self, tokens):
        self.tokens = tokens
        self.index = 0

    def peek(self):
        return self.tokens[self.index] if self.index < len(self.tokens) else None

    def take(self):
        token = self.peek()
        if token is not None:
            self.index += 1
        return token

    def expression(self):
        """Evaluate addition and subtraction from left to right."""
        result = self.term()
        while self.peek() in ("+", "-"):
            operator = self.take()
            operand = self.term()
            result = result + operand if operator == "+" else result - operand
        return result

    def term(self):
        """Resolve multiplication and division before addition or subtraction."""
        result = self.factor()
        while self.peek() in ("*", "/"):
            operator = self.take()
            operand = self.factor()
            result = result * operand if operator == "*" else result / operand
        return result

    def factor(self):
        """Read an integer, a unary minus, or a parenthesized expression."""
        token = self.take()
        if token == "-":
            return -self.factor()
        if token == "(":
            result = self.expression()
            if self.take() != ")":
                raise ValueError("Expected a closing parenthesis")
            return result
        if token is not None and token.isascii() and token.isdigit():
            return int(token)
        if token is None:
            raise ValueError("Expected an operand at the end of the expression")
        raise ValueError(f"Expected an operand, found {token!r}")


def evaluate(tokens):
    """Evaluate a complete token stream and reject any trailing tokens."""
    evaluator = Evaluator(tokens)
    result = evaluator.expression()
    if evaluator.peek() is not None:
        raise ValueError(f"Unexpected trailing token {evaluator.peek()!r}")
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("expressions", nargs="+", help="Quote each expression")
    arguments = parser.parse_args()
    status = 0

    for expression in arguments.expressions:
        print(f"Expression: {expression}")
        try:
            tokens = tokenize(expression)
            print(f"Tokens:     {tokens}")
            print(f"Result:     {evaluate(tokens)}")
        except (ValueError, ZeroDivisionError, OverflowError, RecursionError) as error:
            print(f"Error:      {error}")
            status = 1
        print()

    return status


if __name__ == "__main__":
    raise SystemExit(main())
