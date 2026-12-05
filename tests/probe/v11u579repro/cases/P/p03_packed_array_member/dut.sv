package pk;
  typedef struct packed { logic [3:0][7:0] A; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{A: 32'h1F2E3D4C, T: 8'd5}) (output logic [15:0] o);
  assign o = P.A[1:0];
endmodule
