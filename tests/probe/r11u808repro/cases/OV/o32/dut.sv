module top(output int o);
  localparam p = 4'b1111 + 4'b0001;
  assign o = p;
endmodule
