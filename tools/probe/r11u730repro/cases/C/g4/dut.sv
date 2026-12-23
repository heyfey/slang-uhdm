package pack;
  typedef logic [1:0] e_t;
  typedef e_t [0:4][0:1] f_t;
  typedef struct packed { f_t U; } s_t;
  localparam s_t D = '{
    U: '{'{default: 2'd1}, '{default: 2'd0}, '{default: 2'd0},
         '{default: 2'd0}, '{default: 2'd1}} };
endpackage
module dut(output logic [19:0] o);
  import pack::*;
  assign o = D.U;
endmodule
