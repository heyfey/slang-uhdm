interface ifc;
  logic [7:0] d;
endinterface
module top (output logic [7:0] o);
  ifc u[2] ();
  assign o = u[0].d;
endmodule
