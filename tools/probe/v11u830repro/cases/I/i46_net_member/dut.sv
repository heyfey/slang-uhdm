interface ifc;
  wire [3:0] q [0:3];
endinterface
module sub (ifc p, output logic o);
  assign o = p.q[1   ][2];
endmodule
module top (output logic o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
