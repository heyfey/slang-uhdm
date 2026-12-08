module top(output real o);
  if (1) begin : g
    localparam real p = 1.0/0.0;
    assign o = p;
  end
endmodule
