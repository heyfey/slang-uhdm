package p;
  typedef enum logic [3:0] { E0 = 4'd0, E3 = 4'd3 } e_t;
  typedef struct packed { e_t hi; logic [3:0] lo; } st_t;
  parameter st_t RV = '{hi: E3, lo: 4'h5};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
