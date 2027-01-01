module m (input [3:0] a, output [3:0] b, output [3:0] c);
    assign c = a;`ifndef X assign b = a; `endif
endmodule
