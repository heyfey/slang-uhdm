module top(output int o);
  localparam int A = 5;
  assign o = (A ^ 1) + 2;
endmodule
