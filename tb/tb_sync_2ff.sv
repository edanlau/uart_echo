//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/30/2026 03:10:29 PM
// Design Name: 
// Module Name: tb_sync_2ff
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

`timescale 1ns / 1ps
module tb_sync_2ff;

logic clk = 0;
// For instance 1
logic d1 = 0;
logic q1;

logic d1_one_ago;
logic d1_two_ago;
//For instance 2
logic [1:0] d2 = 2'b11;
logic [1:0] q2;

logic [1:0] d2_one_ago;
logic [1:0] d2_two_ago;

int n_errors = 0;

always #5 clk = ~clk;

//module instantiation

sync_2ff #(
        .WIDTH (1),
        .INIT (1'b1)
) dut1 (
        .clk (clk),
        .d (d1),
        .q (q1)
);

sync_2ff #(
        .WIDTH (2),
        .INIT (2'b00)
 ) dut2 (
        .clk (clk),
        .d (d2),
        .q (q2)
 );
        
//Test
initial begin
    #1;
    if (q1 !== 1'b1) begin
    $error("q1 should be INIT (1'b1) but got %b",q1);
        n_errors++;
    end
    
    if (q2 !== 2'b00) begin
        $error("q2 should be INIT (2'b00) but got %b",q2);
        n_errors++;
    end
    
    repeat (3) @(negedge clk); //wait 3 cycles, starting d values are now in q

    // change d values
    d1 = 1'b1;
    d2 = 2'b00;

    @(negedge clk); //wait one cycle to check for change
    if (q1 !== 1'b0) begin
        $error("q1 should still be 1'b0 but got %b",q1);
        n_errors++;
    end

    if (q2 !== 2'b11) begin
        $error("q2 should still be 2'b11 but got %b",q2);
        n_errors++;
    end

    @(negedge clk); //wait another cycle (new values should now be in q)
    if (q1 !== 1'b1) begin
        $error("q1 should have changed to 1'b1 but got %b",q1);
        n_errors++;
    end

    if (q2 !== 2'b00) begin
        $error("q2 should have changed to 2'b00 but got %b",q2);
        n_errors++;
    end

    d1_one_ago = 1'b1;
    d1_two_ago = 1'b1;
    
    d2_one_ago = 2'b00;
    d2_two_ago = 2'b00;
    
    

    repeat (200) begin
        @(negedge clk);
        
        //change the history variables
        d1_two_ago = d1_one_ago;
        d1_one_ago = d1;
        
        d2_two_ago = d2_one_ago;
        d2_one_ago = d2;

        //new random value for d2
        d1 = $urandom;
        d2 = $urandom;

        //check if q1 equals d1_two_ago
        if (q1 !== d1_two_ago) begin
            $error("q1 should be %b but got %b",d1_two_ago, q1);
            n_errors++;
        end
        //check if q2 equals d2_two_ago
        if (q2 !== d2_two_ago) begin
            $error("q2 should be %b but got %b",d2_two_ago, q2);
            n_errors++;
        end
    end


    if (n_errors === 0) begin
        $display("passed");
    end
    else begin
        $display("failed");
    end
    $finish;
end
        

endmodule
