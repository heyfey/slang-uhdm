module top(input a, output b);
  integer iv = 1;
  assign #(iv+1) b = a;
endmodule
