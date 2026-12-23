module top(output int o);
  localparam p = (2'b11 + 2'b01) inside {3'b100};
  assign o = p;
endmodule
