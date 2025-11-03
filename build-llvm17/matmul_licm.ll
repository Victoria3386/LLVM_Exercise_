; ModuleID = '../lib/matmul_canonical.ll'
source_filename = "matmul.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [4 x i8] c"%f\0A\00", align 1

; Function Attrs: nofree nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @matmul(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef writeonly %2) local_unnamed_addr #0 {
  br label %4

4:                                                ; preds = %9, %3
  %5 = phi i64 [ 0, %3 ], [ %10, %9 ]
  br label %7

6:                                                ; preds = %9
  ret void

7:                                                ; preds = %12, %4
  %8 = phi i64 [ 0, %4 ], [ %14, %12 ]
  br label %16

9:                                                ; preds = %12
  %10 = add nuw nsw i64 %5, 1
  %11 = icmp eq i64 %10, 512
  br i1 %11, label %6, label %4, !llvm.loop !5

12:                                               ; preds = %16
  %.lcssa = phi double [ %23, %16 ]
  %13 = getelementptr inbounds [512 x double], ptr %2, i64 %5, i64 %8
  store double %.lcssa, ptr %13, align 8, !tbaa !8
  %14 = add nuw nsw i64 %8, 1
  %15 = icmp eq i64 %14, 512
  br i1 %15, label %9, label %7, !llvm.loop !12

16:                                               ; preds = %16, %7
  %17 = phi i64 [ 0, %7 ], [ %24, %16 ]
  %18 = phi double [ 0.000000e+00, %7 ], [ %23, %16 ]
  %19 = getelementptr inbounds [512 x double], ptr %0, i64 %5, i64 %17
  %20 = load double, ptr %19, align 8, !tbaa !8
  %21 = getelementptr inbounds [512 x double], ptr %1, i64 %17, i64 %8
  %22 = load double, ptr %21, align 8, !tbaa !8
  %23 = tail call double @llvm.fmuladd.f64(double %20, double %22, double %18)
  %24 = add nuw nsw i64 %17, 1
  %25 = icmp eq i64 %24, 512
  br i1 %25, label %12, label %16, !llvm.loop !13
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fmuladd.f64(double, double, double) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr nocapture) #1

; Function Attrs: nofree nounwind uwtable
define dso_local i32 @main() local_unnamed_addr #3 {
  %1 = alloca [512 x [512 x double]], align 16
  %2 = alloca [512 x [512 x double]], align 16
  %3 = alloca [512 x [512 x double]], align 16
  call void @llvm.lifetime.start.p0(i64 2097152, ptr nonnull %1) #5
  call void @llvm.lifetime.start.p0(i64 2097152, ptr nonnull %2) #5
  call void @llvm.lifetime.start.p0(i64 2097152, ptr nonnull %3) #5
  br label %4

4:                                                ; preds = %31, %0
  %5 = phi i64 [ 0, %0 ], [ %32, %31 ]
  br label %34

6:                                                ; preds = %.preheader, %10
  %7 = phi i64 [ %11, %10 ], [ 0, %.preheader ]
  br label %8

8:                                                ; preds = %13, %6
  %9 = phi i64 [ 0, %6 ], [ %15, %13 ]
  br label %17

10:                                               ; preds = %13
  %11 = add nuw nsw i64 %7, 1
  %12 = icmp eq i64 %11, 512
  br i1 %12, label %27, label %6, !llvm.loop !5

13:                                               ; preds = %17
  %.lcssa = phi double [ %24, %17 ]
  %14 = getelementptr inbounds [512 x double], ptr %3, i64 %7, i64 %9
  store double %.lcssa, ptr %14, align 8, !tbaa !8
  %15 = add nuw nsw i64 %9, 1
  %16 = icmp eq i64 %15, 512
  br i1 %16, label %10, label %8, !llvm.loop !12

17:                                               ; preds = %17, %8
  %18 = phi i64 [ 0, %8 ], [ %25, %17 ]
  %19 = phi double [ 0.000000e+00, %8 ], [ %24, %17 ]
  %20 = getelementptr inbounds [512 x double], ptr %1, i64 %7, i64 %18
  %21 = load double, ptr %20, align 8, !tbaa !8
  %22 = getelementptr inbounds [512 x double], ptr %2, i64 %18, i64 %9
  %23 = load double, ptr %22, align 8, !tbaa !8
  %24 = tail call double @llvm.fmuladd.f64(double %21, double %23, double %19)
  %25 = add nuw nsw i64 %18, 1
  %26 = icmp eq i64 %25, 512
  br i1 %26, label %13, label %17, !llvm.loop !13

27:                                               ; preds = %10
  %28 = getelementptr inbounds [512 x [512 x double]], ptr %3, i64 0, i64 511, i64 511
  %29 = load double, ptr %28, align 8, !tbaa !8
  %30 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, double noundef %29)
  call void @llvm.lifetime.end.p0(i64 2097152, ptr nonnull %3) #5
  call void @llvm.lifetime.end.p0(i64 2097152, ptr nonnull %2) #5
  call void @llvm.lifetime.end.p0(i64 2097152, ptr nonnull %1) #5
  ret i32 0

31:                                               ; preds = %34
  %32 = add nuw nsw i64 %5, 1
  %33 = icmp eq i64 %32, 512
  br i1 %33, label %.preheader, label %4, !llvm.loop !14

.preheader:                                       ; preds = %31
  br label %6

34:                                               ; preds = %34, %4
  %35 = phi i64 [ 0, %4 ], [ %44, %34 ]
  %36 = add nuw nsw i64 %35, %5
  %37 = trunc i64 %36 to i32
  %38 = sitofp i32 %37 to double
  %39 = getelementptr inbounds [512 x [512 x double]], ptr %1, i64 0, i64 %5, i64 %35
  store double %38, ptr %39, align 8, !tbaa !8
  %40 = sub nsw i64 %5, %35
  %41 = trunc i64 %40 to i32
  %42 = sitofp i32 %41 to double
  %43 = getelementptr inbounds [512 x [512 x double]], ptr %2, i64 0, i64 %5, i64 %35
  store double %42, ptr %43, align 8, !tbaa !8
  %44 = add nuw nsw i64 %35, 1
  %45 = icmp eq i64 %44, 512
  br i1 %45, label %31, label %34, !llvm.loop !15
}

; Function Attrs: nofree nounwind
declare noundef i32 @printf(ptr nocapture noundef readonly, ...) local_unnamed_addr #4

attributes #0 = { nofree nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nofree nounwind uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{!"Ubuntu clang version 17.0.6 (9ubuntu1)"}
!5 = distinct !{!5, !6, !7}
!6 = !{!"llvm.loop.mustprogress"}
!7 = !{!"llvm.loop.unroll.disable"}
!8 = !{!9, !9, i64 0}
!9 = !{!"double", !10, i64 0}
!10 = !{!"omnipotent char", !11, i64 0}
!11 = !{!"Simple C/C++ TBAA"}
!12 = distinct !{!12, !6, !7}
!13 = distinct !{!13, !6, !7}
!14 = distinct !{!14, !6, !7}
!15 = distinct !{!15, !6, !7}
