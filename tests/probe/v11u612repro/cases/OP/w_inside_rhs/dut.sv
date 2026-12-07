module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A inside {B === 3, 5};
  assign o = P;
endmodule
