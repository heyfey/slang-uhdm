package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 16'hA5C3, T: 8'd5}) (output logic [1:0] o);
  assign o[0] = P.F[9];
  assign o[1] = P.F[0];
endmodule
