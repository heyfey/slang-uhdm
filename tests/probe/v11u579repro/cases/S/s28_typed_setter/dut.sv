package pk;
  typedef logic [15:0] w_t;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: w_t'(16'hA5C3), T: 8'd5}) (output logic o);
  assign o = P.F[9];
endmodule
