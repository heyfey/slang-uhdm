package pk;
  typedef struct packed { logic [7:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = cfg_t'(16'hA5C3)) (output logic [3:0] o);
  assign o = P.F[5:2];
endmodule
