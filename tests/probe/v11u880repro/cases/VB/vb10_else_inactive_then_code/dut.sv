`define A
module m (input [3:0] a, output [3:0] b, output [3:0] c);
`ifdef A assign b = a; `else assign b = ~a; `endif assign c = a;
endmodule
