module top(output int o);
  localparam int p = 2'b11 + 2'b01;
  assign o = p;
endmodule
