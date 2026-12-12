package p;
  typedef struct packed { logic [3:0] a; logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter LV = 4'h5;
  parameter st_t RV = '{hi: 4'h3, lo: LV, default: '0};
endpackage
module child #(parameter bit [11:0] R = '0) (output logic [11:0] o);
  assign o = R;
endmodule
module dut import p::*; (output logic [11:0] o);
  child #(.R(RV)) u (.o(o));
endmodule
