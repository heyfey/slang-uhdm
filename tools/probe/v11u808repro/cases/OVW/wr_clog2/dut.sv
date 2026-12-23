module top(output int o);
  localparam p = $clog2(2'b11 + 2'b01);
  assign o = p;
endmodule
