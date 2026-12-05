package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 4'hA, T: 8'd5}) (output logic [3:0] o);
  assign o = P.F[11:8];
endmodule
