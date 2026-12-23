package pk;
  typedef struct packed { logic [7:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter logic [7:0] A = 8'h96, parameter cfg_t P = {A, 8'h3C}) (output logic [3:0] o);
  assign o = P.F[5:2];
endmodule
