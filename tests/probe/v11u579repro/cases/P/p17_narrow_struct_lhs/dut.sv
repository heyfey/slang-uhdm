package pk;
  typedef struct packed { logic [15:0] F; logic [7:0] T; } cfg_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{F: 16'hA5C3, T: 8'd5}) (output s_t o);
  assign o = P.F[11:4];
endmodule
