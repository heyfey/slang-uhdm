module top(output int o);
  localparam p = (2'b11 + 2'b01) & 3'b111;
  assign o = p;
endmodule
