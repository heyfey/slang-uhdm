interface bif #(parameter type T = int) ();
  T u;
endinterface
module dut (output logic o);
  typedef int my_t;
  bif #(.T(my_t)) b ();
  assign o = ^b.u;
endmodule
