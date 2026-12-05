package pk;
  typedef struct packed { logic [15:0] W; } in_t;
  typedef struct packed { in_t I; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{I: '{W: 16'hABCD}, T: 8'd5}) (output logic [7:0] o);
  assign o = P.I.W[11:4];
endmodule
