package pa;
  typedef enum logic [1:0] { DIS, PAR, MRG } u_t;
  typedef u_t [0:2][0:1] row2_t;
  typedef struct packed { logic [11:0] C; row2_t D; } s3_t;
  localparam s3_t P3 = '{C: '{default: 2'b01}, D: '{'{PAR, PAR}, '{default: DIS}, '{default: MRG}}};
endpackage
module dut (output logic [23:0] o3);
  import pa::*;
  localparam s3_t Q3 = P3;
  assign o3 = Q3;
endmodule
