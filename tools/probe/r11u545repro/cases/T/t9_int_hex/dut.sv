module top (output int o);
  localparam int T [2] = '{32'hFF, 'h10};
  assign o = T[1];
endmodule
