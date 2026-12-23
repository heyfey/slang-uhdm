module top(output int o);
  localparam p = 1'b0 ? 1'b0 : (2'b11 === 2'b01);
  assign o = p;
endmodule
