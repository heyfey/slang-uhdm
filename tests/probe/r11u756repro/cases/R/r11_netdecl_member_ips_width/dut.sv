package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
  } s_t;
  localparam s_t C0 = '{a: 4, b: 2};
  typedef struct packed {
    logic [7:0] pc;
    logic [7:0] q;
  } r_t;
endpackage
module top
  import p::*;
#(localparam s_t L = C0
  , localparam W = L.a
  )
  (input r_t rv, output logic [3:0] y);
  wire [W-1:0] z = rv.pc[0+:W]; assign y = z;
endmodule
