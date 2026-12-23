module top(output int o);
  localparam logic [2'b11 + 2'b01:0] p = 1;
  assign o = p;
endmodule
