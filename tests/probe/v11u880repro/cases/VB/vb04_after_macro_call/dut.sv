`define A
`define M(x) x
module m (input [3:0] a, output [3:0] b, output [3:0] c);
    assign b = `M(a); `ifdef A assign c = a; `endif
endmodule
