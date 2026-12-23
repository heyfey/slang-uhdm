interface ifc #(parameter int W = 2, parameter type T = logic [1:0]) ();
  T x;
  logic [W-1:0] y;
endinterface
module top (output logic [1:0] o);
  ifc u[2] ();
  assign o = u[0].x ^ u[1].y;
endmodule
