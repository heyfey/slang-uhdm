package pk;
  typedef struct packed { logic [31:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter int B = 4, parameter cfg_t P = '{F: 32'hDEADBEEF, T: 8'd5}) (output logic [7:0] o);
  assign o = P.F[B*2+7:B*2];
endmodule
