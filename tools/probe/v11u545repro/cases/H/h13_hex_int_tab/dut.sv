module top (output int o);
  localparam int T [2] = '{0, 32'hFFFF_0000};
  assign o = T[1];
endmodule
