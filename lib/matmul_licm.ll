; ModuleID = '../lib/matmul_canonical.ll'
source_filename = "../lib/matmul.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [4 x i8] c"%f\0A\00", align 1

; Function Attrs: nofree nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @matmul(ptr nocapture noundef readonly %0, ptr nocapture noundef readonly %1, ptr nocapture noundef writeonly %2) local_unnamed_addr #0 {
  br label %4

4:                                                ; preds = %7, %3
  %5 = phi i64 [ 0, %3 ], [ %8, %7 ]
  br label %10

6:                                                ; preds = %7
  ret void

7:                                                ; preds = %10
  %8 = add nuw nsw i64 %5, 1
  %9 = icmp eq i64 %8, 512
  br i1 %9, label %6, label %4, !llvm.loop !5

10:                                               ; preds = %10, %4
  %11 = phi i64 [ 0, %4 ], [ %18, %10 ]
  %12 = getelementptr inbounds [512 x double], ptr %0, i64 %5, i64 %11
  %13 = load double, ptr %12, align 8, !tbaa !8
  %14 = getelementptr inbounds [512 x double], ptr %1, i64 %5, i64 %11
  %15 = load double, ptr %14, align 8, !tbaa !8
  %16 = tail call double @llvm.fmuladd.f64(double %13, double 2.000000e+00, double %15)
  %17 = getelementptr inbounds [512 x double], ptr %2, i64 %5, i64 %11
  store double %16, ptr %17, align 8, !tbaa !8
  %18 = add nuw nsw i64 %11, 1
  %19 = icmp eq i64 %18, 512
  br i1 %19, label %7, label %10, !llvm.loop !12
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

4:                                                ; preds = %25, %0
  %5 = phi i64 [ 0, %0 ], [ %26, %25 ]
  br label %28

6:                                                ; preds = %.preheader, %8
  %7 = phi i64 [ %9, %8 ], [ 0, %.preheader ]
  br label %11

8:                                                ; preds = %11
  %9 = add nuw nsw i64 %7, 1
  %10 = icmp eq i64 %9, 512
  br i1 %10, label %21, label %6, !llvm.loop !5

11:                                               ; preds = %11, %6
  %12 = phi i64 [ 0, %6 ], [ %19, %11 ]
  %13 = getelementptr inbounds [512 x double], ptr %1, i64 %7, i64 %12
  %14 = load double, ptr %13, align 8, !tbaa !8
  %15 = getelementptr inbounds [512 x double], ptr %2, i64 %7, i64 %12
  %16 = load double, ptr %15, align 8, !tbaa !8
  %17 = tail call double @llvm.fmuladd.f64(double %14, double 2.000000e+00, double %16)
  %18 = getelementptr inbounds [512 x double], ptr %3, i64 %7, i64 %12
  store double %17, ptr %18, align 8, !tbaa !8
  %19 = add nuw nsw i64 %12, 1
  %20 = icmp eq i64 %19, 512
  br i1 %20, label %8, label %11, !llvm.loop !12

21:                                               ; preds = %8
  %22 = getelementptr inbounds [512 x [512 x double]], ptr %3, i64 0, i64 511, i64 511
  %23 = load double, ptr %22, align 8, !tbaa !8
  %24 = tail call i32 (ptr, ...) @printf(ptr noundef nonnull dereferenceable(1) @.str, double noundef %23)
  call void @llvm.lifetime.end.p0(i64 2097152, ptr nonnull %3) #5
  call void @llvm.lifetime.end.p0(i64 2097152, ptr nonnull %2) #5
  call void @llvm.lifetime.end.p0(i64 2097152, ptr nonnull %1) #5
  ret i32 0

25:                                               ; preds = %28
  %26 = add nuw nsw i64 %5, 1
  %27 = icmp eq i64 %26, 512
  br i1 %27, label %.preheader, label %4, !llvm.loop !13

.preheader:                                       ; preds = %25
  br label %6

28:                                               ; preds = %28, %4
  %29 = phi i64 [ 0, %4 ], [ %38, %28 ]
  %30 = add nuw nsw i64 %29, %5
  %31 = trunc i64 %30 to i32
  %32 = sitofp i32 %31 to double
  %33 = getelementptr inbounds [512 x [512 x double]], ptr %1, i64 0, i64 %5, i64 %29
  store double %32, ptr %33, align 8, !tbaa !8
  %34 = sub nsw i64 %5, %29
  %35 = trunc i64 %34 to i32
  %36 = sitofp i32 %35 to double
  %37 = getelementptr inbounds [512 x [512 x double]], ptr %2, i64 0, i64 %5, i64 %29
  store double %36, ptr %37, align 8, !tbaa !8
  %38 = add nuw nsw i64 %29, 1
  %39 = icmp eq i64 %38, 512
  br i1 %39, label %25, label %28, !llvm.loop !14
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
