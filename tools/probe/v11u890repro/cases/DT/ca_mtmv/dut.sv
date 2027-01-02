module top(input a, output b);
  integer iv = 1;
  assign #(iv:2:3) b = a;
endmodule
