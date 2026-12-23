module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A ? (A -> B) : 2;
  assign o = P;
endmodule
