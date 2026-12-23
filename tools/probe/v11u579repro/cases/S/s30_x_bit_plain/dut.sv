package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 16'hA5Cx, T: 8'd5}) (output logic o);
  assign o = P.F[1];
endmodule
