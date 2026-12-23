package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  typedef struct packed { in_t s; logic [7:0] g; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{s: 8'h96, g: 8'd5}) (output logic o);
  assign o = P.s[2];
endmodule
