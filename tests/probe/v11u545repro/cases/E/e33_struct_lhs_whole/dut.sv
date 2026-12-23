module top #(parameter int P = 0) (input logic [3:0] x, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  s_t s;
  assign s = (P != 0) ? x : 4'b0110;
  assign o = s;
endmodule
