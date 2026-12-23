module top(output int o);
  localparam p = 8'hFF + 8'h01;
  assign o = p;
endmodule
