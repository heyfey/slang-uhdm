package pk;
  typedef struct packed { logic [11:4] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 8'hA6, T: 8'd5}) (output logic o);
  assign o = P.F[5];
endmodule
