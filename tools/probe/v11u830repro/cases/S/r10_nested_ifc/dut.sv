interface inner;
  logic [3:0] q [0:3];
endinterface
interface outer;
  inner x ();
endinterface
module sub (outer p, output logic [3:0] o);
  assign o = p.x.q[1   ];
endmodule
module top (output logic [3:0] o);
  outer i ();
  sub u (.p(i), .o(o));
endmodule
