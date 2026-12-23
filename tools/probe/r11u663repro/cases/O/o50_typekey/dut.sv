package p;
  typedef logic [3:0] nib_t;
  typedef struct packed { nib_t hi; nib_t lo; } st_t;
  parameter st_t RV = '{nib_t: 4'h5};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o);
  child #(.R(p::RV)) u (.o(o));
endmodule
