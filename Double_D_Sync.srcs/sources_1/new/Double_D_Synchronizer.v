`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: IMR Engineering, LLC
// Engineer: Hab Collector, Principal Engineer
// 
// Create Date: 04/25/2026 06:51:59 AM
// Design Name: Double_D_Synchronizer
// Module Name: Double_D_Synchronizer
// Project Name: Double_D_Sync
// Target Devices: xc7a100tcsg324-1
// Tool Versions: 2024.2
// Description: A double D Synchronizer to sync clock domains or async inputs to a clock domain
// 
// Dependencies: 
// 
// Revision: 1.0
// Revision 0.01 - File Created
// Additional Comments: Ideas Made Real
// 
//////////////////////////////////////////////////////////////////////////////////


module Double_D_Synchronizer
(
    input wire Clock,
    input wire Reset_n,
    input wire AsyncInput,
    output wire SyncOutput
);

reg Stage1;
reg Stage2;

assign SyncOutput = Stage2;

always @(posedge Clock)
begin
    if (Reset_n == 1'b0)
    begin
        Stage1 <= 1'b0;
        Stage2 <= 1'b0;
    end
    else
    begin
        Stage1 <= AsyncInput;
        Stage2 <= Stage1;
    end
end
        
endmodule
