module top(output int o);
  localparam int A = 5;
  localparam int P = A === 'x;
  assign o = P;
endmodule
