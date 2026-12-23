package p;
  typedef struct packed { logic [1:0] hi; logic lo; } st_t;
  parameter st_t RV = '{hi: 2'b10, lo: 1'b1};
endpackage
module child #(parameter bit [2:0] R = 3'b000) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = R[i];
  end
endmodule
module dut(output logic [2:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
