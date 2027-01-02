module top(input a, output b);
  integer iv;
  wire #(iv,2) w = a;
  assign b = w;
endmodule
