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
  always_comb begin
    case (a)
      p.q[0   ].n: o = 1;
      default: o = 0;
    endcase
  end
endmodule

module top (input logic a, input logic [1:0] sel, output logic [3:0] o);
  ifc i ();
  sub u (.p(i), .a(a), .sel(sel), .o(o));
endmodule
