`define A
module m (input [3:0] a, `ifdef A output [3:0] b, `endif output [3:0] c);
    assign b = a;
    assign c = a;
endmodule
