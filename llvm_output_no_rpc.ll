; ModuleID = '<string>'
source_filename = "<string>"
target datalayout = "e-m:e-p:32:32-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

; Function Attrs: uwtable
define void @__modinit__(i8* nocapture readnone %.1) local_unnamed_addr #0 personality i32 (...)* @__artiq_personality !dbg !5 {
entry:
  call void @rtio_init(), !dbg !9
  %UNN.6.i.i = call i64 @rtio_get_counter(), !dbg !16
  %UNN.7.i.i = add i64 %UNN.6.i.i, 125000, !dbg !16
  call void @at_mu(i64 %UNN.7.i.i), !dbg !17
  %UNN.4.i.i = call i64 @rtio_get_counter(), !dbg !18
  %UNN.5.i.i = add i64 %UNN.4.i.i, 125000, !dbg !18
  %.12.i.i = call i64 @now_mu(), !dbg !21
  %UNN.7.i1.i = icmp slt i64 %.12.i.i, %UNN.5.i.i, !dbg !21
  br i1 %UNN.7.i1.i, label %if.body.i.i, label %_Z30artiq_run_no_rpc_test.test.runzz.exit, !dbg !22

if.body.i.i:                                      ; preds = %entry
  call void @at_mu(i64 %UNN.5.i.i), !dbg !23
  br label %_Z30artiq_run_no_rpc_test.test.runzz.exit, !dbg !23

_Z30artiq_run_no_rpc_test.test.runzz.exit:        ; preds = %entry, %if.body.i.i
  call void @rtio_output(i32 10496, i32 1), !dbg !24
  call void @delay_mu(i64 100000000), !dbg !30
  call void @rtio_output(i32 10496, i32 0), !dbg !31
  call void @delay_mu(i64 100000000), !dbg !35
  ret void, !dbg !36
}

declare i32 @__artiq_personality(...)

declare void @delay_mu(i64) local_unnamed_addr

declare void @rtio_init() local_unnamed_addr

; Function Attrs: inaccessiblememonly nounwind
declare i64 @rtio_get_counter() local_unnamed_addr #1

declare void @at_mu(i64) local_unnamed_addr

declare i64 @now_mu() local_unnamed_addr

; Function Attrs: inaccessiblememonly
declare void @rtio_output(i32, i32) local_unnamed_addr #2

attributes #0 = { uwtable }
attributes #1 = { inaccessiblememonly nounwind }
attributes #2 = { inaccessiblememonly }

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
!9 = !DILocation(line: 331, column: 8, scope: !10, inlinedAt: !12)
!10 = distinct !DISubprogram(name: "_Z32artiq.coredevice.core.Core.resetI26artiq.coredevice.core.CoreEzz", linkageName: "_Z32artiq.coredevice.core.Core.resetI26artiq.coredevice.core.CoreEzz", scope: !11, file: !11, line: 327, type: !6, scopeLine: 327, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!11 = !DIFile(filename: "core.py", directory: "/nix/store/0kzvjkicdpnv34jsrnyk9wr4a2f7l3h6-python3-3.12.10-env/lib/python3.12/site-packages/artiq/coredevice")
!12 = distinct !DILocation(line: 54, column: 8, scope: !13, inlinedAt: !15)
!13 = distinct !DISubprogram(name: "_Z30artiq_run_no_rpc_test.test.runzz", linkageName: "_Z30artiq_run_no_rpc_test.test.runzz", scope: !14, file: !14, line: 53, type: !6, scopeLine: 53, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!14 = !DIFile(filename: "no_rpc_test.py", directory: "")
!15 = distinct !DILocation(line: 1, scope: !5)
!16 = !DILocation(line: 332, column: 14, scope: !10, inlinedAt: !12)
!17 = !DILocation(line: 332, column: 8, scope: !10, inlinedAt: !12)
!18 = !DILocation(line: 341, column: 18, scope: !19, inlinedAt: !20)
!19 = distinct !DISubprogram(name: "_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz", linkageName: "_Z41artiq.coredevice.core.Core.break_realtimeI26artiq.coredevice.core.CoreEzz", scope: !11, file: !11, line: 335, type: !6, scopeLine: 335, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!20 = distinct !DILocation(line: 55, column: 8, scope: !13, inlinedAt: !15)
!21 = !DILocation(line: 342, column: 11, scope: !19, inlinedAt: !20)
!22 = !DILocation(line: 342, column: 8, scope: !19, inlinedAt: !20)
!23 = !DILocation(line: 343, column: 12, scope: !19, inlinedAt: !20)
!24 = !DILocation(line: 49, column: 8, scope: !25, inlinedAt: !27)
!25 = distinct !DISubprogram(name: "_Z33artiq.coredevice.ttl.TTLOut.set_oI27artiq.coredevice.ttl.TTLOutEzz", linkageName: "_Z33artiq.coredevice.ttl.TTLOut.set_oI27artiq.coredevice.ttl.TTLOutEzz", scope: !26, file: !26, line: 48, type: !6, scopeLine: 48, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!26 = !DIFile(filename: "ttl.py", directory: "/nix/store/0kzvjkicdpnv34jsrnyk9wr4a2f7l3h6-python3-3.12.10-env/lib/python3.12/site-packages/artiq/coredevice")
!27 = distinct !DILocation(line: 57, column: 8, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "_Z30artiq.coredevice.ttl.TTLOut.onI27artiq.coredevice.ttl.TTLOutEzz", linkageName: "_Z30artiq.coredevice.ttl.TTLOut.onI27artiq.coredevice.ttl.TTLOutEzz", scope: !26, file: !26, line: 52, type: !6, scopeLine: 52, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!29 = distinct !DILocation(line: 56, column: 8, scope: !13, inlinedAt: !15)
!30 = !DILocation(line: 57, column: 8, scope: !13, inlinedAt: !15)
!31 = !DILocation(line: 49, column: 8, scope: !25, inlinedAt: !32)
!32 = distinct !DILocation(line: 65, column: 8, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "_Z31artiq.coredevice.ttl.TTLOut.offI27artiq.coredevice.ttl.TTLOutEzz", linkageName: "_Z31artiq.coredevice.ttl.TTLOut.offI27artiq.coredevice.ttl.TTLOutEzz", scope: !26, file: !26, line: 60, type: !6, scopeLine: 60, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !3, retainedNodes: !8)
!34 = distinct !DILocation(line: 58, column: 8, scope: !13, inlinedAt: !15)
!35 = !DILocation(line: 59, column: 8, scope: !13, inlinedAt: !15)
!36 = !DILocation(line: 1, scope: !5)
