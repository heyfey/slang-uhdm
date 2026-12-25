interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  localparam int A [0:1] = '{1, 2};
  r_t q [0:3];
  logic [7:0] v;
  logic [3:0] m [0:3][0:1];
  modport mp (output q, input v);
endinterface

module sub (ifc.mp p, input logic a, output logic [3:0] o);
  assign p.q[0   ].n = a;
  assign o = 0;
endmodule

module top (input logic a, output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .a(a), .o(o));
endmodule
