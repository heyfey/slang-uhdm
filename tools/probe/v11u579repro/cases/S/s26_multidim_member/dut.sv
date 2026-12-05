package pk;
  typedef struct packed { logic [1:0][3:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 8'hA6, T: 8'd5}) (output logic [3:0] o);
  assign o = P.F[1];
endmodule
