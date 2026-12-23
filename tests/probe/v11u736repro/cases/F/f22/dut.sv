package cfg;
  parameter int AW = 2;
  parameter bit [AW-1:0] HI = 2'd2;
  parameter logic [1:0] LO = 2'b01;
  typedef logic [1:0] two_t;
  parameter two_t TT = 2'd3;
  typedef enum logic [1:0] { K0, K1, K2 } k_t;
  typedef struct packed { logic en; logic [AW+1:0] addr; } r_t;
  parameter r_t R = '{ en: 1'b1, addr: {LO, HI} };
  parameter r_t R2 = '{ en: 1'b0, addr: {HI, HI} };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
