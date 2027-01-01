`define A
`define Q
module m (input [3:0] a, output [3:0] b, output [3:0] c);
`undef Q `ifdef A assign b = a; `endif
    assign c = a;
endmodule
