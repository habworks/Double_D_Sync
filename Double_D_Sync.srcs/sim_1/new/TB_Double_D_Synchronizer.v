`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: IMR Engineering
// Engineer: Hab Collector
// 
// Create Date: 04/25/2026 08:26:13 AM
// Design Name: Double D Synchronizer
// Module Name: TB_Double_D_Synchronizer
// Project Name: Double_D_Sync
// Target Devices: XC7A100TCSG324-X
// Tool Versions: 2024.2
// Description: Uses two flip-flops in series to safely synchronize an asynchronous input to the system clock and reduce metastability risk.
// 
// Dependencies: 
// 
// Revision: 1.0
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module TB_Double_D_Synchronizer();
reg Clock;
reg Reset_n;
reg AsyncInput;
wire SyncOutput;

Double_D_Synchronizer UUT
(
    .Clock(Clock),
    .Reset_n(Reset_n),
    .AsyncInput(AsyncInput),
    .SyncOutput(SyncOutput)
);

initial 
begin
    Clock = 1'b0;
    forever #5 Clock = ~Clock;
end

initial
begin
    Reset_n = 1'b0;
    AsyncInput = 1'b0;

    #20;
    Reset_n = 1'b1;

    #13;
    AsyncInput = 1'b1;

    #37;
    AsyncInput = 1'b0;

    #22;
    AsyncInput = 1'b1;

    #41;
    AsyncInput = 1'b0;

    #100;
    $stop;
end

endmodule
