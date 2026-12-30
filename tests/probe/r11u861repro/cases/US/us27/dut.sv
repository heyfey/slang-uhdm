module top;
  logic [7:0] a;
  initial $display("%d", a);
  initial $my_t(a);
endmodule
