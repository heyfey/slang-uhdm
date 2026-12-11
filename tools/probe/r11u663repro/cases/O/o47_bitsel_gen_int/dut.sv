package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter st_t RV = '{hi: 4'h3, lo: 4'h5};
endpackage
module child #(parameter int unsigned R = '0) (output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = R[i];
  end
endmodule
module dut(output logic [7:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
