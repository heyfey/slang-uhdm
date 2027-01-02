module top(input a, output b);
  time tv;
  wire #(tv) w = a;
  assign b = w;
endmodule
