module top #(parameter int P = 0) (input logic [1:0] x, output logic [1:0] o);
  typedef struct packed { logic a; logic b; } s_t;
  s_t s;
  assign s.a = (P != 0) ? (x == 2'd1) : 1'b0;
  assign s.b = 1'b1;
  assign o = s;
endmodule
