package q;
  parameter QV = 4'h7;
  parameter logic [3:0] QT = 4'h8;
endpackage
package p;
  import q::*;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter st_t A = '{hi: QV, lo: QT};
  parameter st_t B = '{hi: q::QV, lo: 4'h1};
  parameter LV = 4'h5;
  parameter st_t C = '{hi: LV, lo: q::QT};
endpackage
package r;
  import p::st_t;
  import p::LV;
  parameter st_t D = '{hi: LV, lo: 4'h2};
endpackage
module dut #(parameter logic [3:0] MP = 4'h4) (output logic [7:0] o [6]);
  import p::*;
  localparam logic [3:0] ML = 4'hc;
  localparam st_t E = '{hi: MP, lo: ML};
  localparam st_t F = '{hi: LV, lo: ML};
  assign o[0] = A;
  assign o[1] = B;
  assign o[2] = C;
  assign o[3] = r::D;
  assign o[4] = E;
  assign o[5] = F;
endmodule
