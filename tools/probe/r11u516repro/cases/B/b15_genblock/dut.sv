module top(output int o);
  logic [3:0][7:0] pk;
  if (1) begin : g
    assign o = $bits(pk[1]);
  end
endmodule
