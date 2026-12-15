# Engineering Reference Review

**Reviewed: 15 December 2026.** This review covers all 35 files inventoried in the project reference collection: 12 PDFs, 2 RAR archives and 21 legacy CAD/netlist/status artifacts. The PDF review focused on processor architecture, interfaces, board integration and test methodology; it was not a line-by-line audit of every page of the long manuals. Legacy binary schematics were inspected for component and signal identifiers, not fully rendered or electrically verified. Archive entries were extracted in memory for SHA-256 comparison with loose copies.

## A. Blackfin reference manuals (4 files)

| Document | Relevant sections and findings |
| --- | --- |
| ADSP-BF531_BF532_BF533.pdf (64 PDF pages) | Table 1 (p. 3) compares the pin/code-compatible BF531, BF532 and BF533; they differ in clock-speed grades and L1 memory. Processor overview identifies two SPORTs, eight peripheral DMA channels, two memory DMA streams, SPI, timers, PPI and external-memory controller. These are device capabilities, not populated-board evidence. |
| ADSP-BF533_hwr_rev3.6.pdf (884 PDF pages) | Hardware Reference rev. 3.6, Ch. 9 DMA and Ch. 12 Serial Port Controllers are the key primary sources. Ch. 9 covers mapping, descriptor/autobuffer, 1D/2D stride and interrupt timing; Ch. 12 covers clocks, frame sync, multichannel windows, slot selection and packing. See [SPORT](SPORT_TDM_Interface.md) and [DMA](DMA_Architecture.md). |
| 402257434ADSP_BF533_EZ_KIT_Lite_Manual_Rev._1_3.pdf (108 PDF pages) | Evaluation system manual, Ch. 2 memory/board configuration and Ch. 3 interfaces. SPORT0 connects to an AD1836 audio codec; SPORT and SPI expansion signals are exposed. This is a useful initial audio-bring-up example, not the custom Si32260 PBX board. |
| 50_bf_cc_rtl_mn_rev_5.4.pdf (1,422 PDF pages) | VisualDSP++ 5.0 C/C++ compiler and runtime manual rev. 5.4. Relevant topics: memory sections, map files, volatile MMR access, compiler optimizations and interrupt-handler support. It is background for low-level C/debugging; it does not establish that the Linux project used VisualDSP++ as its cross-compiler. |

Official public ADI references: [processor data sheet](https://www.analog.com/media/en/technical-documentation/data-sheets/ADSP-BF531_BF532_BF533.pdf), [BF533 hardware reference](https://www.analog.com/media/en/dsp-documentation/processor-manuals/adsp-bf533_hwr_rev3.6.pdf).

## B. Si32260 reference material (4 files)

| Document | Relevant findings |
| --- | --- |
| AN381 — Si3226x ProSLIC Designer's Guide, Rev. 1.4 (374 PDF pages) | Section 2.2 explains system clocks, SPI transactions and PCM; section 2.3 discusses wideband/companding; section 3 covers board hardware, power, PCB layout and protection. Architectural conclusions are summarized independently in [SLIC interface](Si32260_Interface.md). |
| Si3226x Rev C PCM-SPI Dual Channel ProSLIC Rev. 1.4 (59 PDF pages) | Cross-checked device family and interface sections. The supplied document is marked **Confidential**. The original document, illustrations, detailed register tables and unpublished specifications are not reproduced here. |
| Si32260CQC20SL0EVB-Layout_rev_4_0 (17 PDF pages) | Visually reviewed the primary/secondary assembly views, layer artwork, mask/paste outputs and fabrication drawing (p. 13). This is a vendor evaluation-board layout reference, not a photograph or layout of the actual PBX. |
| AN889 Rev. 0.5 (18 PDF pages) | Silicon Labs Connect Quick-Start Guide for a sub-GHz wireless stack. Unrelated to ProSLIC PCM/SPI integration; excluded from PBX design evidence. |

## C. Third-party IP04/IP08 reference schematics (4 PDFs)

| Document | Relevant findings |
| --- | --- |
| ip04_sch.pdf (3 sheets) | IP04 open hardware reference: BF532 processor/clock/reset, external memory, DM9000A Ethernet, CPLD, and modular telephony connection. Sheet 3 has a license and design attribution; this is not the portfolio owner's original design. |
| ip08-v1.0_sch.pdf (6 sheets) | ATCOM reference: processor sheet, two DM9000A interfaces, SDRAM/NAND/SPI flash, telephony-module connectors, USB-related circuitry, CPLD and power. |
| IP08-v1.1_sch.pdf (6 sheets) | Same broad architecture with revisions in the telephony-module interface (sheet 3) including individual buffered clock branches, termination/population options and module select routing. See [hardware reference comparison](Hardware_Reference_Review.md). |
| reference.pdf (73 logical pages extracted) | IMS Bench SIPp reference documentation. Useful for planning repeatable SIP workload scenarios, configuration and reporting, not circuit design or evidence of measured performance. |

## D. Historical Blackfin board files (23 artifacts)

The two RAR archives were readable and their 14 file payloads match the corresponding loose files by SHA-256. The BF531 five-sheet group also occurs in a second loose directory; all five payloads are identical. This is one design group with duplicate copies, not three independently verified revisions.

| File / group | Review result |
| --- | --- |
| 531-circuit-R2.rar | Five schematic payloads; duplicate copies identified by hash. |
| 527c-mainboard.rar | One PCB and eight schematic/database/netlist payloads; matches loose BF527 files (nine file payloads total). |
| BF531.SCH (2 loose copies) | BF531 processor symbol and memory, SPORT0/1, SPI, UART, GPIO and clock/reset identifiers. |
| Connector.sch (2 copies) | SPORT0/1, primary/secondary data, SPI and I2C connector identifiers. |
| Dm9000.SCH (2 copies) | DM9000A Ethernet interface identifiers. |
| Mem.SCH (2 copies) | SDRAM and parallel NOR flash component identifiers. |
| Power.SCH (2 copies) | Power/rail and UART-level-interface identifiers. |
| Status Report.Txt | Historical BOM generation status, zero output files; no evidence of a completed BOM. |
| BF527SOCKET.Sch | BF527 socket and multiplexed digital peripheral identifiers. |
| TOP.Sch | Hierarchical sheet identifiers and major peripheral groups. |
| TOP.NET | Text netlist corroborates BF527 peripheral groups including networking, SD and serial interfaces. |
| TOP.DDB | Legacy Protel design database; limited string inspection corroborates sheet names. |
| audio_codec.SCH | WM8750 audio codec identifier; this is not evidence of Si32260 on the BF527 board. |
| phy.sch | RTL8201CP/IP101 and MII/RMII identifiers; different Ethernet architecture from DM9000A host interface. |
| LCD.Sch | LCD interface and PWM identifiers. |
| POWER.Sch (BF527 group) | Board power and USB supply identifiers. |
| uart&sd.Sch | UART level conversion and SD/MMC interface identifiers. |
| BF527C-intergration -R2-20071217.PCB | Legacy Protel PCB format, dated 2007-12-17 in metadata. Layout not rendered; layer stack, trace geometry and DRC status not verified. |

## Provenance boundary

No source schematic in the reviewed files has yet been confirmed as the final Blackfin + Si32260 PBX assembly. The filenames, board-family labels, and third-party examples do not prove which processor/line-module revision was shipped. Original CAD, firmware, private Drive links and restricted PDFs remain outside this public repository.
