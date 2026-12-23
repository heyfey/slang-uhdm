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
module top
  import p::*;
#(localparam W = 2)
  (input r_t rv, output logic [5:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    wire [1:0] z = rv.pc[i*W+:W];
    assign y[i*2+:2] = z;
  end
endmodule
