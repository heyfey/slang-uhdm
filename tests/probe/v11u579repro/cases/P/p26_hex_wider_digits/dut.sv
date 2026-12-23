package pk;
  typedef struct packed { logic [5:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 6'h2B, T: 8'd5}) (output logic [3:0] o);
  assign o = P.F[5:2];
endmodule
