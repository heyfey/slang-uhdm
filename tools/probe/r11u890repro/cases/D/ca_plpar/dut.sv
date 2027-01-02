module top(input a, output b);
  localparam L = 3;
  assign #(L) b = a;
endmodule
