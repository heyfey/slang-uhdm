module top(input a, output b);
  integer iv;
  assign #(iv+1) b = a;
endmodule
