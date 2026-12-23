module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = B ? 2 : (A -> B);
  assign o = P;
endmodule
