module top(output int o);
  localparam p = 1'b1 ? ((2'b11 + 2'b01) === 3'b100) : 1'b0;
  assign o = p;
endmodule
