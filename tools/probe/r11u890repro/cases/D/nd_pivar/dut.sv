module top(input a, output b);
  integer iv;
  wire #(iv) w = a;
  assign b = w;
endmodule
