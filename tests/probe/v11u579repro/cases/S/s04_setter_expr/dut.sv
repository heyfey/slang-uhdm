package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter int W = 6, parameter cfg_t P = '{F: W + 3, T: 8'd5}) (output logic o);
  assign o = P.F[3];
endmodule
