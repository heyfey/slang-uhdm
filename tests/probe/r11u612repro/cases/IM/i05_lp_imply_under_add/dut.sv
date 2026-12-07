module top(output int o);
  localparam int A = 1, B = 0;
  localparam int P = (A -> B) + 1;
  assign o = P;
endmodule
