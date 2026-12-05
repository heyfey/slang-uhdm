package pk;
  typedef struct packed { logic [79:0] W; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{W: 80'h1234_5678_9ABC_DEF0_1357, T: 8'd5}) (output logic [7:0] o);
  assign o = P.W[71:0];
endmodule
