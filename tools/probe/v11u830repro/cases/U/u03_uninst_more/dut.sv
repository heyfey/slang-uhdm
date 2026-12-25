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
  localparam int K = 2;
  assign o[0] = p.q[K - 1].n;
  assign o[1] = p.q[$bits(p.v) - 7].n;
  assign o[2] = p.q[1 /* c */].s[p.D];
  assign w = p.q[2 ].s[p.D +: 2];
  assign p.q[3   ].n = o[0];
  for (genvar g = 0; g < 3; g++) begin : gg
    logic x;
    assign x = p.q[g ].n ^ p.q[1   ].s[g];
  end
endmodule

module top (output logic t);
  assign t = 1'b0;
endmodule
