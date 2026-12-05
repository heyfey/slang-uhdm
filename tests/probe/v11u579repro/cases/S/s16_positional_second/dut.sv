package pk;
  typedef struct packed { logic [7:0] T; logic [15:0] F; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{8'd5, 16'hA5C3}) (output logic o);
  assign o = P.F[9];
endmodule
