package pk;
  typedef struct packed { logic [7:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 8'o17, T: 8'd5}) (output logic [3:0] o);
  assign o = P.F[3:0];
endmodule
