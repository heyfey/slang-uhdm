module top (output int o);
  localparam int T [2] = '{5, 11};
  assign o = T[1];
endmodule
