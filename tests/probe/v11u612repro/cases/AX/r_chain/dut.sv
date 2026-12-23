module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = P + 1;
  localparam int R = Q * 2;
  assign o = R;
endmodule
