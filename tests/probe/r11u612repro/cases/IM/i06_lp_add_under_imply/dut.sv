module top(output int o);
  localparam int A = 1, B = 0;
  localparam int P = (A + B) -> B;
  assign o = P;
endmodule
