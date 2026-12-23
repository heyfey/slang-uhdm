module top(output int o);
  localparam p = 2'b11 + 3'b001;
  assign o = p;
endmodule
