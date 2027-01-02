// landing 885 z01: parameters declared inside subroutines and in instances of generate blocks
module leaf #(parameter W = 4, parameter integer D = 2) (input [W-1:0] a, output [W-1:0] y);
  assign y = a + D;
endmodule
module dut (input [7:0] a, output [7:0] y, output [7:0] z, output reg [7:0] r);
  function [7:0] f1(input [7:0] x);
    parameter K = 3;
    localparam integer L = 5;
    f1 = x + K + L;
  endfunction
  function automatic integer f2(input integer x);
    localparam [3:0] M = 4'd9;
    return x * M;
  endfunction
  task t1(input [7:0] x, output [7:0] o);
    parameter integer T = 7;
    o = x ^ T;
  endtask
  genvar i;
  generate
    for (i = 0; i < 2; i = i + 1) begin : g
      wire [3:0] w;
      leaf #(.W(4), .D(i + 1)) u (.a(a[i*4 +: 4]), .y(w));
      assign y[i*4 +: 4] = w;
    end
    if (1) begin : h
      leaf #(8, 3) v (.a(a), .y(z));
    end
  endgenerate
  always @* begin
    t1(f1(a), r);
    r = r + f2(2);
  end
endmodule
