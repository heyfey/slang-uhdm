interface ifc;
  typedef struct packed { logic [1:0] c; } in_t;
  typedef struct packed { in_t [1:0] b; } r_t;
  r_t q [0:3];
endinterface
module sub (ifc p, output logic [1:0] o);
  assign o = p.q[1   ].b[1 ].c;
endmodule
module top (output logic [1:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
