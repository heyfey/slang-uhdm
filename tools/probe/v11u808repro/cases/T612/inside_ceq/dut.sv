module top(output int o);
  localparam p = (2'b11 === 2'b01) inside {1'b0};
  assign o = p;
endmodule
