package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  parameter st_t RV = '{hi: 4'h3, lo: 4'h5};
endpackage
interface child #(parameter int unsigned R = '0) (output logic [7:0] o);
  assign o = R;
endinterface
module dut(output logic [7:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
