module top(input a, output b);
  integer iv = 1;
  wire #(iv:2:3) w = a;
  assign b = w;
endmodule
