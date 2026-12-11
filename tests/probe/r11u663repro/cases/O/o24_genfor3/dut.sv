package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter st_t RV = '{hi: 4'h3, lo: 4'h5};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o);
  for (genvar g = 0; g < 3; g++) begin : gl
    child #(.R(p::RV)) u (.o());
  end
  assign o = '0;
endmodule
