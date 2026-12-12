package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } in_t;
  typedef struct packed { logic [3:0] hi; logic [3:0] mid; logic [3:0] lo; e_t e; in_t n; } st_t;
  parameter LV = 4'h5;
  parameter logic [3:0] MV = 4'h6;
  parameter in_t NV = '{a: 2'd1, b: 2'd2};
  parameter st_t RV = '{lo: LV, hi: MV, mid: LV + 4'h1, e: E2, n: '{a: NV.b, b: 2'd3}};
  parameter st_t SV = '{hi: LV, mid: LV, lo: LV, e: E0, n: NV};
endpackage
module dut import p::*; (output logic [17:0] o, output logic [17:0] q);
  assign o = RV;
  assign q = SV;
endmodule
