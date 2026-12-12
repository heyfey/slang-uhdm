package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  typedef struct { logic [3:0] hi; int lo; } un_t;
  parameter LV = 4'h5;
  localparam int IV = 7;
  parameter signed [3:0] SG = -4'sd2;
  parameter UV = 9;
  parameter st_t P0 = '{4'h3, LV};
  parameter st_t P1 = '{default: LV};
  localparam st_t P2 = '{hi: SG, lo: LV};
  parameter un_t P3 = '{hi: LV, lo: IV};
  parameter st_t P4 = '{hi: UV, default: 4'h1};
  parameter st_t P5 = {LV, 4'h2};
endpackage
module dut import p::*; (output logic [7:0] o [5], output int oi);
  assign o[0] = P0;
  assign o[1] = P1;
  assign o[2] = P2;
  assign o[3] = P4;
  assign o[4] = P5;
  assign oi = P3.lo + P3.hi;
endmodule
