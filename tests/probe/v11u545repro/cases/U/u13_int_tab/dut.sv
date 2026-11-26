module top (output int o);
  localparam int T [3] = '{32'h10, 32'd20, 32'b11};
  assign o = T[0];
endmodule
