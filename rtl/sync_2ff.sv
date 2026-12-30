`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 06:06:05 PM
// Design Name: 
// Module Name: sync_2ff
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sync_2ff #(
    parameter int WIDTH = 1,
    parameter logic [WIDTH-1:0] INIT = '0
)(
    input logic                 clk,
    input logic [WIDTH-1:0]     d,
    output logic [WIDTH-1:0]    q
    
    );
    (* ASYNC_REG = "TRUE" *) logic [WIDTH-1:0] stage1 = INIT;
    (* ASYNC_REG = "TRUE" *) logic [WIDTH-1:0] stage2 = INIT;
    
    always_ff @(posedge clk)
begin
    stage1 <= d;
    stage2 <= stage1;
end

assign q = stage2;
    
endmodule
