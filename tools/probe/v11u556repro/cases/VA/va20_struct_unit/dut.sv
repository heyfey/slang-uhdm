typedef struct packed { logic [3:0] a; logic b; } s_t;
s_t sv = '{a: 4'h2, b: 1'b1};
module top(output logic [3:0] o, output logic p);
  assign o = sv.a;
  assign p = sv.b;
endmodule
