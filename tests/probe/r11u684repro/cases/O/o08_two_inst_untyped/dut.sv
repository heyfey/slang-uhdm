package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter LV = 4'h5;
  parameter st_t RV = '{hi: 4'h3, lo: LV};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [15:0] o);
  child #(.R(p::RV)) u1 (.o(o[7:0]));
  child #(.R(p::RV)) u2 (.o(o[15:8]));
endmodule
