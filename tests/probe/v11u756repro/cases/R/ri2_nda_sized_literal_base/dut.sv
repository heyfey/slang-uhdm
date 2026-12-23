package p;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
  } s_t;
  localparam s_t C0 = '{a: 4, b: 2};
endpackage
module top
  import p::*;
#(localparam s_t L = C0
  , localparam W = L.a
  )
  (input logic [7:0] x, output logic [3:0] y);
  wire [3:0] z = x[4'd0+:W] & 4'hf; assign y = z;
endmodule
