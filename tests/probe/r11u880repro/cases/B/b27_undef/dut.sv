`define X
module m (input [3:0] a, output [3:0] b, output [3:0] c);
`undef X assign b = a;
    assign c = a;
endmodule
