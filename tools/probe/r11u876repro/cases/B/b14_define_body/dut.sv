`define A
`define BODY `ifdef A assign b = a; `endif
module m (input [3:0] a, output [3:0] b, output [3:0] c);
    `BODY
    assign c = a;
endmodule
