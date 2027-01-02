module top(input a, output b);
  integer iv = 1;
  wire #(iv) w = a;
  assign b = w;
endmodule
