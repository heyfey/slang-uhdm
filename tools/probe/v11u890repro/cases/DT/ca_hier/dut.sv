module top(input a, output b);
  integer iv = 1;
  assign #(top.iv) b = a;
endmodule
