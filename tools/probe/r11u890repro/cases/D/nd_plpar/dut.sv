module top(input a, output b);
  localparam L = 3;
  wire #(L) w = a;
  assign b = w;
endmodule
