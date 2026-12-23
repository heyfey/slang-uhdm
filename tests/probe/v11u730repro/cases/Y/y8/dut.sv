package pa;
  typedef enum logic [1:0] { DIS, PAR, MRG } u_t;
  typedef u_t [0:3] r_t;
  typedef struct packed { r_t A; } s_t;
  localparam s_t P1 = '{A: '{PAR, PAR, PAR, PAR}};
endpackage
module dut (output logic [7:0] o1);
  import pa::*;
  localparam s_t Q1 = P1;
  assign o1 = Q1.A;
endmodule
