package p;
  typedef logic [7:0] f_t;
  typedef f_t [0:1] a_t;
endpackage
module dut (input logic [15:0] i, output logic [7:0] o);
  typedef struct packed {
    p::a_t R;
  } s_t;
  s_t v;
  assign v = i;
  assign o = v.R[0];
endmodule
