module top(output real o, output real o2);
  parameter real P = 2.0;
  localparam real Q = P;
  localparam real R = Q;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam real G = P;
  end
  if (1) begin : h
    localparam real H = P;
  end
  assign o = R + g[0].G + h.H;
  assign o2 = Q;
endmodule
