module top(input a, output b);
  integer iv;
  assign #(iv) b = a;
endmodule
