module top(output int o);
  localparam int A = 1, B = 0;
  localparam int P = (A -> B) ? 3 : 4;
  assign o = P;
endmodule
