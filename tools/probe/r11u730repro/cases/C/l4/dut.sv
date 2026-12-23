package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:2][0:1] f_t;
  typedef struct packed { f_t U; } s_t;
  localparam s_t D = '{ U: '{'{default: PARALLEL}, '{default: DISABLED}, '{default: PARALLEL}} };
endpackage
module sub(output logic [11:0] o);
  import pack::*;
  assign o = D.U;
endmodule
module dut(output logic [35:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.o(o[i*12 +: 12]));
  end
endmodule
