package p;
  typedef struct packed { logic [3:0] a; logic [3:0] hi; logic [3:0] lo; } st_t;
  localparam logic [3:0] LV = 4'h5;
  parameter st_t RV = '{hi: 4'h3, lo: LV, default: '0};
endpackage
module dut(output logic [11:0] o);
  assign o = p::RV;
endmodule
