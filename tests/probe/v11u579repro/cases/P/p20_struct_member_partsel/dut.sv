package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  typedef struct packed { in_t I; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{I: '{a: 4'hA, b: 4'h5}, T: 8'd5}) (output logic [3:0] o);
  assign o = P.I[5:2];
endmodule
