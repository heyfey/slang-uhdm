interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  localparam int W = 4;
  r_t q [0:3];
  logic [7:0] v;
endinterface

module sub #(parameter int P = 1) (ifc p, output logic [1:0] o);
  assign o = p.q[0   ].s[$clog2(p.W)-1:0];
endmodule

module top (output logic [1:0] o);
  ifc i ();
  sub u (.p(i), .o(o));
endmodule
