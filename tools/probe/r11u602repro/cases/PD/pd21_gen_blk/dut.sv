module top(output int o);
  if (1) begin : g
    reg [3:0] la [1:-1];
    assign o = la[0];
  end
endmodule
