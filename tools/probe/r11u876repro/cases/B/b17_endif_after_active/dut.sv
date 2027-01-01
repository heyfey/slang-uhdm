module m (input [3:0] a, output [3:0] b, output [3:0] c);
`ifndef X
    assign b = a;
  `endif assign c = a;
endmodule
