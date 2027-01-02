module top(input a, output b);
  integer iv;
  assign #(iv,2) b = a;
endmodule
