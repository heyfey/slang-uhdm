interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  bif b ();
  assign o = b.u;
endmodule
