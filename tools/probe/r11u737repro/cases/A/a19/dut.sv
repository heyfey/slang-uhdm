package q;
  typedef logic [7:0] f_t;
  typedef f_t [0:1] a_t;
endpackage
package p;
  import q::*;
  typedef struct packed {
    a_t R;
    logic [1:0] C;
  } s_t;
endpackage
module dut (input p::s_t i, output logic [7:0] o);
  assign o = i.R[0];
endmodule
