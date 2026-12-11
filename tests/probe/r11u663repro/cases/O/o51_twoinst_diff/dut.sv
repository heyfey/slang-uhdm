package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter st_t RV = '{hi: 4'h3, lo: 4'h5};
  parameter st_t RG = '{hi: 4'h6, lo: 4'h1};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o, output logic [7:0] o2);
  child #(.R(p::RV)) u (.o(o));
  child #(.R(p::RG)) u2 (.o(o2));
endmodule
