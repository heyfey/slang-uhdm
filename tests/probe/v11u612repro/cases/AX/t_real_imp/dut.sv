module top(output int o);
  localparam real A = 1.5, B = 0.0;
  localparam int P = A -> B;
  assign o = P;
endmodule
