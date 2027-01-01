`define A
module m (input [3:0] a, output [3:0] b, output [3:0] c);
`ifdef A `ifndef X assign b = a; `endif `endif assign c = a;
endmodule
