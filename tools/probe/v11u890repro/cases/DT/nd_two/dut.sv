module top(input a, output b);
  wire #(1,2) w = a;
  assign b = w;
endmodule
