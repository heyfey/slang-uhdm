interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  r_t q [0:3];
  logic [7:0] v;
  modport mp (input q, input v);
endinterface

module sub #(parameter int P = 1) (ifc.mp p, output logic o);
  assign o = p.q[p.D].n;
endmodule

module top (output logic o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
