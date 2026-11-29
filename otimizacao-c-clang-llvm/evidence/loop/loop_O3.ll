; ModuleID = 'loop.c'
source_filename = "loop.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [10 x i8] c"Sum: %lu\0A\00", align 1

; Function Attrs: nofree norecurse nosync nounwind memory(none) uwtable
define dso_local i64 @sum_values(i32 noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq i32 %0, 0
  br i1 %2, label %33, label %3

3:                                                ; preds = %1
  %4 = icmp ult i32 %0, 4
  br i1 %4, label %30, label %5

5:                                                ; preds = %3
  %6 = and i32 %0, -4
  br label %7

7:                                                ; preds = %7, %5
  %8 = phi i32 [ 0, %5 ], [ %23, %7 ]
  %9 = phi <2 x i64> [ zeroinitializer, %5 ], [ %21, %7 ]
  %10 = phi <2 x i64> [ zeroinitializer, %5 ], [ %22, %7 ]
  %11 = phi <2 x i32> [ <i32 0, i32 1>, %5 ], [ %24, %7 ]
  %12 = add <2 x i32> %11, splat (i32 2)
  %13 = lshr <2 x i32> %11, splat (i32 3)
  %14 = lshr <2 x i32> %12, splat (i32 3)
  %15 = xor <2 x i32> %13, %11
  %16 = xor <2 x i32> %14, %12
  %17 = and <2 x i32> %15, splat (i32 255)
  %18 = and <2 x i32> %16, splat (i32 255)
  %19 = zext nneg <2 x i32> %17 to <2 x i64>
  %20 = zext nneg <2 x i32> %18 to <2 x i64>
  %21 = add <2 x i64> %9, %19
  %22 = add <2 x i64> %10, %20
  %23 = add nuw i32 %8, 4
  %24 = add <2 x i32> %11, splat (i32 4)
  %25 = icmp eq i32 %23, %6
  br i1 %25, label %26, label %7, !llvm.loop !5

26:                                               ; preds = %7
  %27 = add <2 x i64> %22, %21
  %28 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %27)
  %29 = icmp eq i32 %0, %6
  br i1 %29, label %33, label %30

30:                                               ; preds = %3, %26
  %31 = phi i64 [ 0, %3 ], [ %28, %26 ]
  %32 = phi i32 [ 0, %3 ], [ %6, %26 ]
  br label %35

33:                                               ; preds = %35, %26, %1
  %34 = phi i64 [ 0, %1 ], [ %28, %26 ], [ %42, %35 ]
  ret i64 %34

35:                                               ; preds = %30, %35
  %36 = phi i64 [ %42, %35 ], [ %31, %30 ]
  %37 = phi i32 [ %43, %35 ], [ %32, %30 ]
  %38 = lshr i32 %37, 3
  %39 = xor i32 %38, %37
  %40 = and i32 %39, 255
  %41 = zext nneg i32 %40 to i64
  %42 = add i64 %36, %41
  %43 = add nuw i32 %37, 1
  %44 = icmp eq i32 %43, %0
  br i1 %44, label %33, label %35, !llvm.loop !9
}

; Function Attrs: nofree nounwind uwtable
define dso_local noundef i32 @main(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 {
  %3 = icmp sgt i32 %0, 1
  br i1 %3, label %4, label %10

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !10
  %7 = tail call i64 @strtoul(ptr noundef captures(none) %6, ptr noundef null, i32 noundef 10) #5
  %8 = trunc i64 %7 to i32
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %51, label %10

10:                                               ; preds = %2, %4
  %11 = phi i32 [ %8, %4 ], [ 1000000, %2 ]
  %12 = icmp ult i32 %11, 4
  br i1 %12, label %38, label %13

13:                                               ; preds = %10
  %14 = and i32 %11, -4
  br label %15

15:                                               ; preds = %15, %13
  %16 = phi i32 [ 0, %13 ], [ %31, %15 ]
  %17 = phi <2 x i64> [ zeroinitializer, %13 ], [ %29, %15 ]
  %18 = phi <2 x i64> [ zeroinitializer, %13 ], [ %30, %15 ]
  %19 = phi <2 x i32> [ <i32 0, i32 1>, %13 ], [ %32, %15 ]
  %20 = add <2 x i32> %19, splat (i32 2)
  %21 = lshr <2 x i32> %19, splat (i32 3)
  %22 = lshr <2 x i32> %20, splat (i32 3)
  %23 = xor <2 x i32> %21, %19
  %24 = xor <2 x i32> %22, %20
  %25 = and <2 x i32> %23, splat (i32 255)
  %26 = and <2 x i32> %24, splat (i32 255)
  %27 = zext nneg <2 x i32> %25 to <2 x i64>
  %28 = zext nneg <2 x i32> %26 to <2 x i64>
  %29 = add <2 x i64> %17, %27
  %30 = add <2 x i64> %18, %28
  %31 = add nuw i32 %16, 4
  %32 = add <2 x i32> %19, splat (i32 4)
  %33 = icmp eq i32 %31, %14
  br i1 %33, label %34, label %15, !llvm.loop !15

34:                                               ; preds = %15
  %35 = add <2 x i64> %30, %29
  %36 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %35)
  %37 = icmp eq i32 %11, %14
  br i1 %37, label %51, label %38

38:                                               ; preds = %10, %34
  %39 = phi i64 [ 0, %10 ], [ %36, %34 ]
  %40 = phi i32 [ 0, %10 ], [ %14, %34 ]
  br label %41

41:                                               ; preds = %38, %41
  %42 = phi i64 [ %48, %41 ], [ %39, %38 ]
  %43 = phi i32 [ %49, %41 ], [ %40, %38 ]
  %44 = lshr i32 %43, 3
  %45 = xor i32 %44, %43
  %46 = and i32 %45, 255
  %47 = zext nneg i32 %46 to i64
  %48 = add i64 %42, %47
  %49 = add nuw i32 %43, 1
  %50 = icmp eq i32 %49, %11
  br i1 %50, label %51, label %41, !llvm.loop !16

51:                                               ; preds = %41, %34, %4
  %52 = phi i64 [ 0, %4 ], [ %36, %34 ], [ %48, %41 ]
  %53 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i64 noundef %52)
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn
declare i64 @strtoul(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #4

attributes #0 = { nofree norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 21.1.8 (6ubuntu1)"}
!5 = distinct !{!5, !6, !7, !8}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{!"llvm.loop.isvectorized", i32 1}
!8 = !{!"llvm.loop.unroll.runtime.disable"}
!9 = distinct !{!9, !6, !8, !7}
!10 = !{!11, !11, i64 0}
!11 = !{!"p1 omnipotent char", !12, i64 0}
!12 = !{!"any pointer", !13, i64 0}
!13 = !{!"omnipotent char", !14, i64 0}
!14 = !{!"Simple C/C++ TBAA"}
!15 = distinct !{!15, !6, !7, !8}
!16 = distinct !{!16, !6, !8, !7}
