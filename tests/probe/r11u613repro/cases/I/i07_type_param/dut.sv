interface ifc #(parameter type T = logic [1:0]) ();
  T x;
endinterface
module top (output logic [1:0] o);
  ifc u[2] ();
  assign o = u[0].x;
endmodule
