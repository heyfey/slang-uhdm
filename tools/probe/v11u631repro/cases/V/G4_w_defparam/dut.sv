module c #(parameter real Q = 0.5)(output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
module dut(output logic o);
  c u(.o(o));
  defparam u.Q = 1.0;
endmodule
