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
#(parameter W = 4)
  (input r_t rv, output logic [3:0] y);
  wire [3:0] z = rv.pc[0+:W]; assign y = z;
endmodule
