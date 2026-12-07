interface ifc #(parameter type T = logic [1:0]) ();
  T x;
endinterface
module top (output logic [1:0] o);
  ifc u ();
  ifc w[2] ();
  assign o = u.x ^ w[1].x;
endmodule
