module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = (A -> B) inside {1};
  assign o = P;
endmodule
