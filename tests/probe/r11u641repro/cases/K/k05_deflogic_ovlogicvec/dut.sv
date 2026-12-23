interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  bif #(.T(logic [6:0])) b ();
  assign o = b.u[0];
endmodule
