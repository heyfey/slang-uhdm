package p;
  typedef struct packed { logic [3:0] hi; logic [1:0] mid; logic [1:0] lo; } st_t;
  parameter st_t RV = '{hi: 'h3, mid: -2'sd1, lo: 2'b10};
endpackage
module child #(parameter int unsigned R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
