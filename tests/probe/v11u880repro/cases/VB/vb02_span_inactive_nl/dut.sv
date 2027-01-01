`define A
module m (input [3:0] a, output [3:0] b, output [3:0] c);
    assign b = a `ifdef X
       & a
       `else | a `endif ;
    assign c = a;
endmodule
