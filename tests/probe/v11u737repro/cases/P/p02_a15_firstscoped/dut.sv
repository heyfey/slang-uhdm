package p;
  typedef logic [7:0] f_t;
  typedef f_t [0:1] a_t;
  typedef struct packed {
    p::a_t R;
    logic [1:0] C;
  } s_t;
  typedef struct packed {
    logic [1:0] D;
    a_t Q;
  } t_t;
endpackage
module dut (input p::s_t i, output logic [7:0] o);
  assign o = i.R[0];
endmodule
