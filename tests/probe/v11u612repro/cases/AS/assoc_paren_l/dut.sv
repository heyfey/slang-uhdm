module top(output int o);
  localparam int A = 1, B = 0, C = 1, D = 0;
  localparam int P = (A ? B : C) -> D;
  assign o = P;
endmodule
