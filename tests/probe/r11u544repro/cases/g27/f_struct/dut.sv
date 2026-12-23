module dut #(parameter int S = 3) (input logic [7:0] x, output logic [23:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; logic [7:0] c; } s_t;
  s_t s;
  assign s = '{S, x, S + 2};
  assign o = s;
endmodule
