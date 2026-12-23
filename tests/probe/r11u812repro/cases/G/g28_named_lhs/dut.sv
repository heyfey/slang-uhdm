module top(output int o);
  if (1) begin : g
    localparam p = 2'b11 + 2'b01;
    assign o = p;
  end
endmodule
