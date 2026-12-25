interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  localparam int W = 4;
  r_t q [0:3];
  logic [7:0] v;
  r_t r;
endinterface

module sub #(parameter int P = 1) (ifc p, output logic [3:0] o, output logic [1:0] w);
  assign o[0] = p.q[0   ].n;
  assign o[1] = p.q[p.D].n;
  assign o[2] = p.q[1  ].s[2  ];
  assign w = p.q[0   ].s[$clog2(p.W)-1:0];
  if (P == 1) begin : g
    assign o[3] = p.r.s[p.D];
  end
endmodule

module top (output logic t);
  assign t = 1'b0;
endmodule
