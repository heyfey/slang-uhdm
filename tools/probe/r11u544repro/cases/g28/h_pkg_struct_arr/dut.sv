package p;
  typedef struct packed { logic [1:0] a; } s_t;
  typedef s_t [2:0] a_t;
endpackage
module dut (input p::a_t i, output logic [1:0] o);
  assign o = i[1].a;
endmodule
