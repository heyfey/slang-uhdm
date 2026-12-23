package p;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  localparam logic [3:0] LV = 4'h5;
  parameter st_t RV = '{hi: 4'h3, lo: LV};
endpackage
module child #(parameter bit [7:0] R = '0) (output logic [7:0] o);
  assign o = R;
endmodule
module dut(output logic [23:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.R(p::RV)) u (.o(o[i*8 +: 8]));
  end
endmodule
