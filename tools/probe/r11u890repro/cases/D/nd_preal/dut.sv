module top(input a, output b);
  wire #(0.1) w = a;
  assign b = w;
endmodule
