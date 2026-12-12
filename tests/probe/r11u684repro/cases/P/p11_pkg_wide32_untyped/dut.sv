package p;
  typedef struct packed { logic [23:0] w; logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter LV = 4'h5;
  parameter st_t RV = '{w: 24'h0, hi: 4'h3, lo: LV};
endpackage
module dut(output logic [31:0] o);
  assign o = p::RV;
endmodule
