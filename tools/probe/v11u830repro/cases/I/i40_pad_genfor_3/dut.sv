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

module sub #(parameter int P = 1) (ifc p, input logic a, input logic [1:0] sel, output logic [3:0] o);
  localparam int K = 2;
  for (genvar g = 0; g < 3; g++) begin : gg
    logic w;
    assign w = p.q[1   ].n;
  end
  assign o = gg[1].w;
endmodule

module top (input logic a, input logic [1:0] sel, output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .a(a), .sel(sel), .o(o));
endmodule
