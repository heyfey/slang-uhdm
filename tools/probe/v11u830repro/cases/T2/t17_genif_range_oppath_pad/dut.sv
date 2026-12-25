interface ifc;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  localparam int D = 1;
  r_t q [0:3];
  logic [7:0] v;
endinterface

module sub #(parameter int P = 1) (ifc p, input logic a, input logic [1:0] sel, output logic [3:0] o);
  localparam int K = 2;
  if (P == 1) begin : gi
    assign o = p.q[1   ].s[p.D + 1 : 0];
  end
endmodule

module top (input logic a, input logic [1:0] sel, output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .a(a), .sel(sel), .o(o));
endmodule
