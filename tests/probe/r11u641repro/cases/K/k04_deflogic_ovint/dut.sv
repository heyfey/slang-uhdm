interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  bif #(.T(int)) b ();
  assign o = b.u[0];
endmodule
