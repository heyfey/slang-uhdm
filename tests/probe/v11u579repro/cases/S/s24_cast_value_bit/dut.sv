package pk;
  typedef struct packed { logic [7:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = cfg_t'(16'hA5C3)) (output logic o);
  assign o = P.F[5];
endmodule
