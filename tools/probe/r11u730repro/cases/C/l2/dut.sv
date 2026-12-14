package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1] f_t;
  typedef struct packed { f_t U; } s_t;
  localparam s_t D = '{ U: '{'{default: PARALLEL}, '{default: DISABLED}, '{default: PARALLEL}} };
endpackage
module dut(output logic o);
  import pack::*;
  if (D.U[0][0] == PARALLEL) begin : gi
    assign o = 1'b1;
  end else begin : ge
    assign o = 1'b0;
  end
endmodule
