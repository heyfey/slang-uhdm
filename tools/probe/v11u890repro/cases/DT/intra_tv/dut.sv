module top(input a, output b);
  time tv;
  reg r;
  initial r = #(tv) a;
endmodule
