interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif inp);
  assign inp.u = 1'b1;
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b));
  assign o = b.u;
endmodule
