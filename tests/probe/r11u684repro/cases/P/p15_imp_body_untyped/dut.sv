package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter LV = 4'h5;
  parameter st_t RV = '{hi: 4'h3, lo: LV};
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = RV;
endmodule
