module top(output int o);
  localparam int A = -3, B = 1;
  assign o = A ^ B;
endmodule
