module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = 1 ? (A -> B) : 2;
  assign o = P;
endmodule
