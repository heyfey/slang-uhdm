interface ifc;
  logic [1:0][3:0] q [0:3];
endinterface
module sub (ifc p, output logic [3:0] o);
  assign o = p.q[2 ][1 ];
endmodule
module top (output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
