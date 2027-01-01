module m (input [3:0] a, output [3:0] b, output [3:0] c);
    assign c = a; `ifdef X assign b = ~a; `else assign b = a; `endif
endmodule
