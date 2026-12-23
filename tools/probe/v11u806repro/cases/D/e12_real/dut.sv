module c #(parameter real W = 2.0)(output real o);
  localparam real S = W;
  assign o = S;
endmodule
module dut(output real o);
  c u(o);
  defparam u.W = 2.5;
endmodule
