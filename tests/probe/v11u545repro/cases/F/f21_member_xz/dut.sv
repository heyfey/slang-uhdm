module top #(parameter int P = 0) (input logic [7:0] x, output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  s_t s;
  assign s.a = (P != 0) ? x + 8'd1 : 8'bz;
  assign s.b = 8'h1;
  assign o = s;
endmodule
