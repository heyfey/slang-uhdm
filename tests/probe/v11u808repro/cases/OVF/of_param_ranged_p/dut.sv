module top(output int o);
  localparam [3:0] p = 2'b11 + 2'b01;
  assign o = p;
endmodule
