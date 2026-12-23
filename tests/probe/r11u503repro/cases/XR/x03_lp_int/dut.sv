module top(output int o);
  localparam int L = 32'hF0 ^ 32'h3C;
  assign o = L;
endmodule
