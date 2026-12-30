module top;
  logic [7:0] a, b;
  initial $display(a, b[3:0], b[1], a + b);
endmodule
