module sub(output real o);
  parameter real P = 2.5;
  localparam real Q = P;
  assign o = Q;
endmodule
module top(output real o0, output real o1, output real o2);
  real w[3];
  for (genvar i = 0; i < 3; i++) begin : g
    sub #(.P(i * 1.5)) u(w[i]);
  end
  assign o0 = w[0];
  assign o1 = w[1];
  assign o2 = w[2];
endmodule
