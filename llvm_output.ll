; ModuleID = '<string>'
source_filename = "<string>"
target datalayout = "e-m:e-p:32:32-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

@S.sn = private unnamed_addr constant [3 x i8] c"s:n"
@S.what = private unnamed_addr constant [5 x i8] c"what?"

; Function Attrs: uwtable
define void @__modinit__(i8* nocapture readnone %.1) local_unnamed_addr #0 personality i32 (...)* @__artiq_personality !dbg !5 {
entry:
  call fastcc void @_Z23artiq_run_test.test.runzz(), !dbg !9
  ret void, !dbg !9
}

declare i32 @__artiq_personality(...)

; Function Attrs: uwtable
define private fastcc void @_Z23artiq_run_test.test.runzz() unnamed_addr #0 personality i32 (...)* @__artiq_personality !dbg !10 {
entry:
  %rpc.ret.alloc = alloca {}, align 4, !dbg !13
  call void @rtio_init(), !dbg !14
  %UNN.6.i = call i64 @rtio_get_counter(), !dbg !18
  %UNN.7.i = add i64 %UNN.6.i, 125000, !dbg !18
  call void @at_mu(i64 %UNN.7.i), !dbg !19
  %UNN.4.i = call i64 @rtio_get_counter(), !dbg !20
  %UNN.5.i = add i64 %UNN.4.i, 125000, !dbg !20
  %.12.i = call i64 @now_mu(), !dbg !23
  %UNN.7.i3 = icmp slt i64 %.12.i, %UNN.5.i, !dbg !23
  br i1 %UNN.7.i3, label %if.body.i, label %_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz.exit, !dbg !24

if.body.i:                                        ; preds = %entry
  call void @at_mu(i64 %UNN.5.i), !dbg !25
  br label %_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz.exit, !dbg !25

_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz.exit: ; preds = %entry, %if.body.i
  %rpc.ret.ptr = bitcast {}* %rpc.ret.alloc to i8*
  br label %for.head, !dbg !26

for.head:                                         ; preds = %rpc.tail, %_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz.exit
  %IND = phi i32 [ 0, %_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz.exit ], [ %IND.new, %rpc.tail ], !dbg !26
  %CMP = icmp slt i32 %IND, 1000000, !dbg !26
  br i1 %CMP, label %for.body, label %for.tail, !dbg !26

for.body:                                         ; preds = %for.head
  call void @rtio_output(i32 10496, i32 1), !dbg !27
  call void @delay_mu(i64 100000000), !dbg !33
  %rpc.stack = call i8* @llvm.stacksave(), !dbg !13
  %.45 = alloca { i8*, i32 }, align 4, !dbg !13
  %.45.repack = getelementptr inbounds { i8*, i32 }, { i8*, i32 }* %.45, i32 0, i32 0, !dbg !13
  store i8* getelementptr inbounds ([3 x i8], [3 x i8]* @S.sn, i32 0, i32 0), i8** %.45.repack, align 4, !dbg !13
  %.45.repack1 = getelementptr inbounds { i8*, i32 }, { i8*, i32 }* %.45, i32 0, i32 1, !dbg !13
  store i32 3, i32* %.45.repack1, align 4, !dbg !13
  %rpc.args = alloca i8*, align 4, !dbg !13
  %rpc.arg0 = alloca { i8*, i32 }, align 4, !dbg !13
  %rpc.arg0.repack = getelementptr inbounds { i8*, i32 }, { i8*, i32 }* %rpc.arg0, i32 0, i32 0, !dbg !13
  store i8* getelementptr inbounds ([5 x i8], [5 x i8]* @S.what, i32 0, i32 0), i8** %rpc.arg0.repack, align 4, !dbg !13
  %rpc.arg0.repack2 = getelementptr inbounds { i8*, i32 }, { i8*, i32 }* %rpc.arg0, i32 0, i32 1, !dbg !13
  store i32 5, i32* %rpc.arg0.repack2, align 4, !dbg !13
  %0 = bitcast i8** %rpc.args to { i8*, i32 }**, !dbg !13
  store { i8*, i32 }* %rpc.arg0, { i8*, i32 }** %0, align 4, !dbg !13
  call void @rpc_send(i32 1, { i8*, i32 }* nonnull %.45, i8** nonnull %rpc.args), !dbg !13
  call void @llvm.stackrestore(i8* %rpc.stack), !dbg !13
  br label %rpc.head, !dbg !13

for.tail:                                         ; preds = %for.head
  ret void, !dbg !34

rpc.head:                                         ; preds = %rpc.continue, %for.body
  %rpc.ptr = phi i8* [ %rpc.ret.ptr, %for.body ], [ %rpc.alloc, %rpc.continue ], !dbg !13
  %rpc.size.next = call i32 @rpc_recv(i8* %rpc.ptr), !dbg !13
  %rpc.done = icmp eq i32 %rpc.size.next, 0, !dbg !13
  br i1 %rpc.done, label %rpc.tail, label %rpc.continue, !dbg !13

rpc.continue:                                     ; preds = %rpc.head
  %rpc.alloc = alloca i8, i32 %rpc.size.next, align 8, !dbg !13
  br label %rpc.head, !dbg !13

rpc.tail:                                         ; preds = %rpc.head
  call void @llvm.stackrestore(i8* %rpc.stack), !dbg !13
  call void @rtio_output(i32 10496, i32 0), !dbg !35
  call void @delay_mu(i64 100000000), !dbg !34
  %IND.new = add i32 %IND, 1, !dbg !26
  br label %for.head, !dbg !26
}

declare void @delay_mu(i64) local_unnamed_addr

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare i8* @llvm.stacksave() #1

; Function Attrs: nounwind
declare void @rpc_send(i32, { i8*, i32 }*, i8**) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.stackrestore(i8*) #1

declare i32 @rpc_recv(i8*) local_unnamed_addr

declare void @rtio_init() local_unnamed_addr

; Function Attrs: inaccessiblememonly nounwind
declare i64 @rtio_get_counter() local_unnamed_addr #3

declare void @at_mu(i64) local_unnamed_addr

declare i64 @now_mu() local_unnamed_addr

; Function Attrs: inaccessiblememonly
declare void @rtio_output(i32, i32) local_unnamed_addr #4

attributes #0 = { uwtable }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #2 = { nounwind }
attributes #3 = { inaccessiblememonly nounwind }
attributes #4 = { inaccessiblememonly }

!llvm.ident = !{!0}
!llvm.module.flags = !{!1, !2}
!llvm.dbg.cu = !{!3}

!0 = !{!"ARTIQ"}
!1 = !{i32 2, !"Debug Info Version", i32 3}
!2 = !{i32 2, !"Dwarf Version", i32 4}
!3 = distinct !DICompileUnit(language: DW_LANG_Python, file: !4, producer: "ARTIQ", isOptimized: false, runtimeVersion: 0, emissionKind: LineTablesOnly)
!4 = !DIFile(filename: "<synthesized>", directory: "")
!5 = distinct !DISubprogram(name: "__modinit__", linkageName: "__modinit__", scope: !4, file: !4, line: 1, type: !6, scopeLine: 1, spFlags: DISPFlagDefinition, unit: !3, retainedNodes: !8)
!6 = !DISubroutineType(types: !7)
!7 = !{null}
!8 = !{}
!9 = !DILocation(line: 1, scope: !5)
!10 = distinct !DISubprogram(name: "_Z23artiq_run_test.test.runzz", linkageName: "_Z23artiq_run_test.test.runzz", scope: !11, file: !11, line: 55, type: !12, scopeLine: 55, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!11 = !DIFile(filename: "test.py", directory: "")
!12 = !DISubroutineType(cc: DW_CC_nocall, types: !7)
!13 = !DILocation(line: 61, column: 12, scope: !10)
!14 = !DILocation(line: 331, column: 8, scope: !15, inlinedAt: !17)
!15 = distinct !DISubprogram(name: "_Z32artiq.coredevice.core.Core.resetI26artiq.coredevice.core.CoreEzz", linkageName: "_Z32artiq.coredevice.core.Core.resetI26artiq.coredevice.core.CoreEzz", scope: !16, file: !16, line: 327, type: !6, scopeLine: 327, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!16 = !DIFile(filename: "core.py", directory: "/nix/store/0kzvjkicdpnv34jsrnyk9wr4a2f7l3h6-python3-3.12.10-env/lib/python3.12/site-packages/artiq/coredevice")
!17 = distinct !DILocation(line: 56, column: 8, scope: !10)
!18 = !DILocation(line: 332, column: 14, scope: !15, inlinedAt: !17)
!19 = !DILocation(line: 332, column: 8, scope: !15, inlinedAt: !17)
!20 = !DILocation(line: 341, column: 18, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz", linkageName: "_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz", scope: !16, file: !16, line: 335, type: !6, scopeLine: 335, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!22 = distinct !DILocation(line: 57, column: 8, scope: !10)
!23 = !DILocation(line: 342, column: 11, scope: !21, inlinedAt: !22)
!24 = !DILocation(line: 342, column: 8, scope: !21, inlinedAt: !22)
!25 = !DILocation(line: 343, column: 12, scope: !21, inlinedAt: !22)
!26 = !DILocation(line: 58, column: 8, scope: !10)
!27 = !DILocation(line: 49, column: 8, scope: !28, inlinedAt: !30)
!28 = distinct !DISubprogram(name: "_Z33artiq.coredevice.ttl.TTLOut.set_oI27artiq.coredevice.ttl.TTLOutEzz", linkageName: "_Z33artiq.coredevice.ttl.TTLOut.set_oI27artiq.coredevice.ttl.TTLOutEzz", scope: !29, file: !29, line: 48, type: !6, scopeLine: 48, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!29 = !DIFile(filename: "ttl.py", directory: "/nix/store/0kzvjkicdpnv34jsrnyk9wr4a2f7l3h6-python3-3.12.10-env/lib/python3.12/site-packages/artiq/coredevice")
!30 = distinct !DILocation(line: 57, column: 8, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "_Z30artiq.coredevice.ttl.TTLOut.onI27artiq.coredevice.ttl.TTLOutEzz", linkageName: "_Z30artiq.coredevice.ttl.TTLOut.onI27artiq.coredevice.ttl.TTLOutEzz", scope: !29, file: !29, line: 52, type: !6, scopeLine: 52, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!32 = distinct !DILocation(line: 59, column: 12, scope: !10)
!33 = !DILocation(line: 60, column: 12, scope: !10)
!34 = !DILocation(line: 63, column: 12, scope: !10)
!35 = !DILocation(line: 49, column: 8, scope: !28, inlinedAt: !36)
!36 = distinct !DILocation(line: 65, column: 8, scope: !37, inlinedAt: !38)
!37 = distinct !DISubprogram(name: "_Z31artiq.coredevice.ttl.TTLOut.offI27artiq.coredevice.ttl.TTLOutEzz", linkageName: "_Z31artiq.coredevice.ttl.TTLOut.offI27artiq.coredevice.ttl.TTLOutEzz", scope: !29, file: !29, line: 60, type: !6, scopeLine: 60, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!38 = distinct !DILocation(line: 62, column: 12, scope: !10)
