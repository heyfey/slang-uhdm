module top (output int o);
  localparam logic [39:0] T [2] = '{40'h0, 40'b1};
  assign o = T[1];
endmodule
