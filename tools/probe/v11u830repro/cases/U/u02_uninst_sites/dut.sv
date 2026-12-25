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

module sub #(parameter int P = 1) (ifc p, output logic [3:0] o, output logic [3:0] o2,
                                   output logic [1:0] o3, output logic o4, output logic o5);
  assign o = p.q[0   ].s;
  assign o2 = p.q[1  ].s[3:0];
  assign o3 = p.q[2 ].s[p.D +: 2];
  assign o5 = p.q[K - 1].s[ 1 ];
  localparam int K = 2;
  if (P == 1) begin : g
    assign o4 = p.q[0   ].n;
  end
endmodule

module top (output logic [3:0] o);
  ifc i ();
  assign o = i.v[3:0];
endmodule
