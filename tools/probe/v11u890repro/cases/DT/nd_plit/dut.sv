module top(input a, output b);
  wire #(5) w = a;
  assign b = w;
endmodule
