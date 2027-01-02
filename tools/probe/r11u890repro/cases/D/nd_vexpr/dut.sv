module top(input a, output b);
  integer iv;
  wire #(iv+1) w = a;
  assign b = w;
endmodule
