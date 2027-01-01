`define A
`resetall `ifdef A module m (input [3:0] a, output [3:0] b, output [3:0] c); `endif
    assign b = a;
    assign c = a;
endmodule
