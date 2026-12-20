package p;
  typedef struct packed {
    integer unsigned w;
    integer unsigned b;
  } s_t;
  localparam s_t C0 = '{w: 4, b: 2};
  localparam integer PW = 4;
  typedef struct packed {
    logic [7:0] pc;
    logic [7:0] q;
  } r_t;
endpackage
module leaf
  import p::*;
#(parameter s_t L = C0
  , localparam W = L.w
  )
  (input logic [7:0] x, output logic [7:0] y);
  wire [7:0] z = x[0+:W]; assign y = z;
endmodule
module top
  import p::*;
  (input logic [7:0] x, output logic [7:0] y0, output logic [7:0] y1);
  leaf u0 (.x, .y(y0));
  leaf #(.L('{w: 2, b: 1})) u1 (.x, .y(y1));
endmodule
