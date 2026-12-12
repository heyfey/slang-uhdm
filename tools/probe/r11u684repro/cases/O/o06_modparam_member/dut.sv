package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  localparam logic [3:0] LV = 4'h5;
  parameter st_t RV = '{hi: 4'h3, lo: LV};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [7:0] o);
  localparam logic [3:0] MV = 4'h5;
  localparam p::st_t MRV = '{hi: 4'h3, lo: MV};
  child #(.R(MRV)) u (.o(o));
endmodule
