typedef enum logic [1:0] {E0, E1, E2} e_t;
interface ifc;
  logic [3:0] q [0:3];
endinterface
module sub (ifc p, output logic [3:0] o);
  assign o = p.q[E1 ];
endmodule
module top (output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
