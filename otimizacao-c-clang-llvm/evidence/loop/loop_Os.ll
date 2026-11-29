; ModuleID = 'loop.c'
source_filename = "loop.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [10 x i8] c"Sum: %lu\0A\00", align 1

; Function Attrs: nofree norecurse nosync nounwind optsize memory(none) uwtable
define dso_local i64 @sum_values(i32 noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq i32 %0, 0
  br i1 %2, label %25, label %3

3:                                                ; preds = %1
  %4 = add i32 %0, 1
  %5 = and i32 %4, -2
  %6 = add i32 %0, -1
  %7 = insertelement <2 x i32> poison, i32 %6, i64 0
  %8 = shufflevector <2 x i32> %7, <2 x i32> poison, <2 x i32> zeroinitializer
  br label %9

9:                                                ; preds = %9, %3
  %10 = phi i32 [ 0, %3 ], [ %18, %9 ]
  %11 = phi <2 x i64> [ zeroinitializer, %3 ], [ %17, %9 ]
  %12 = phi <2 x i32> [ <i32 0, i32 1>, %3 ], [ %19, %9 ]
  %13 = lshr <2 x i32> %12, splat (i32 3)
  %14 = xor <2 x i32> %13, %12
  %15 = and <2 x i32> %14, splat (i32 255)
  %16 = zext nneg <2 x i32> %15 to <2 x i64>
  %17 = add <2 x i64> %11, %16
  %18 = add i32 %10, 2
  %19 = add <2 x i32> %12, splat (i32 2)
  %20 = icmp eq i32 %18, %5
  br i1 %20, label %21, label %9, !llvm.loop !5

21:                                               ; preds = %9
  %22 = icmp ugt <2 x i32> %12, %8
  %23 = select <2 x i1> %22, <2 x i64> %11, <2 x i64> %17
  %24 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %23)
  br label %25

25:                                               ; preds = %21, %1
  %26 = phi i64 [ 0, %1 ], [ %24, %21 ]
  ret i64 %26
}

; Function Attrs: nofree nounwind optsize uwtable
define dso_local noundef i32 @main(i32 noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 {
  %3 = icmp sgt i32 %0, 1
  br i1 %3, label %4, label %10

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = load ptr, ptr %5, align 8, !tbaa !9
  %7 = tail call i64 @strtoul(ptr noundef captures(none) %6, ptr noundef null, i32 noundef 10) #5
  %8 = trunc i64 %7 to i32
  %9 = icmp eq i32 %8, 0
  br i1 %9, label %33, label %10

10:                                               ; preds = %4, %2
  %11 = phi i32 [ %8, %4 ], [ 1000000, %2 ]
  %12 = add i32 %11, 1
  %13 = and i32 %12, -2
  %14 = add i32 %11, -1
  %15 = insertelement <2 x i32> poison, i32 %14, i64 0
  %16 = shufflevector <2 x i32> %15, <2 x i32> poison, <2 x i32> zeroinitializer
  br label %17

17:                                               ; preds = %17, %10
  %18 = phi i32 [ 0, %10 ], [ %26, %17 ]
  %19 = phi <2 x i64> [ zeroinitializer, %10 ], [ %25, %17 ]
  %20 = phi <2 x i32> [ <i32 0, i32 1>, %10 ], [ %27, %17 ]
  %21 = lshr <2 x i32> %20, splat (i32 3)
  %22 = xor <2 x i32> %21, %20
  %23 = and <2 x i32> %22, splat (i32 255)
  %24 = zext nneg <2 x i32> %23 to <2 x i64>
  %25 = add <2 x i64> %19, %24
  %26 = add i32 %18, 2
  %27 = add <2 x i32> %20, splat (i32 2)
  %28 = icmp eq i32 %26, %13
  br i1 %28, label %29, label %17, !llvm.loop !14

29:                                               ; preds = %17
  %30 = icmp ugt <2 x i32> %20, %16
  %31 = select <2 x i1> %30, <2 x i64> %19, <2 x i64> %25
  %32 = tail call i64 @llvm.vector.reduce.add.v2i64(<2 x i64> %31)
  br label %33

33:                                               ; preds = %29, %4
  %34 = phi i64 [ 0, %4 ], [ %32, %29 ]
  %35 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, i64 noundef %34) #6
  ret i32 0
}

; Function Attrs: mustprogress nocallback nofree nounwind optsize willreturn
declare i64 @strtoul(ptr noundef readonly, ptr noundef captures(none), i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree nounwind optsize
declare noundef i32 @printf(ptr noundef readonly captures(none), ...) local_unnamed_addr #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.vector.reduce.add.v2i64(<2 x i64>) #4

attributes #0 = { nofree norecurse nosync nounwind optsize memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind optsize uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nounwind optsize willreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind optsize "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind optsize }
attributes #6 = { optsize }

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
!9 = !{!10, !10, i64 0}
!10 = !{!"p1 omnipotent char", !11, i64 0}
!11 = !{!"any pointer", !12, i64 0}
!12 = !{!"omnipotent char", !13, i64 0}
!13 = !{!"Simple C/C++ TBAA"}
!14 = distinct !{!14, !6, !7, !8}
