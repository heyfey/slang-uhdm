package pb;
  typedef enum logic [1:0] { DIS, PAR } u_t;
  typedef u_t [0:2][0:1] tab_t;
  typedef struct packed { tab_t U; } impl_t;
  localparam impl_t ALT = '{U: '{'{default: DIS}, '{default: DIS}, '{default: PAR}}};
endpackage
module top (output logic [1:0] a);
  assign a = pb::ALT.U[2][1];
endmodule
