interface bif #(parameter type T = bit) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.u;
endmodule
module dut (output logic o);
  bif b ();
  if (1) begin : g
    c u (.inp(b), .o(o));
  end
endmodule
