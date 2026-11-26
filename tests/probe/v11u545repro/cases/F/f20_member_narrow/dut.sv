module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t s;
  assign s.a = (P != 0) ? x[3:0] + 4'd1 : 8'hF3;
  assign s.b = 4'h1;
  assign o = s;
endmodule
