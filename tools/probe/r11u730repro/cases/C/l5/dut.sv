package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1] f_t;
  typedef struct packed { f_t U; } s_t;
  localparam s_t D = '{ U: '{'{default: PARALLEL}, '{default: DISABLED}, '{default: PARALLEL}} };
endpackage
module sub #(parameter pack::s_t P = pack::D) (output logic [11:0] o);
  assign o = P.U;
endmodule
module dut(output logic [11:0] o1, o2);
  sub u1(.o(o1));
  sub #(.P('{U: '{default: pack::DISABLED}})) u2(.o(o2));
endmodule
