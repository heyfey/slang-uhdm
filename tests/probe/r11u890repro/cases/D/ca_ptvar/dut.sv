module top(input a, output b);
  time tv;
  assign #(tv) b = a;
endmodule
