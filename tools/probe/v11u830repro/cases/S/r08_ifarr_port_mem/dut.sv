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
endinterface

module sub (ifc p [0:1], output logic o);
  assign o = p[1].q[0   ].n;
endmodule
module top (output logic o);
  ifc i [0:1] ();
  sub u (.p(i), .o(o));
endmodule
