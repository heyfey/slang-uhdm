interface bif #(parameter type T = struct packed { logic a; }) ();
  T u;
endinterface
module dut (output logic o);
  bif #(.T(logic [6:0])) b ();
  assign o = b.u[0];
endmodule
