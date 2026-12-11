module top #(parameter P = 1) (output int o);
  time t;
  if (P == 1) begin : g
    assign o = $bits(t);
  end
endmodule
