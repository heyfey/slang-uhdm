module top(output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t m [0:3];
  assign m = '{default: '0};
  assign o = m[0];
endmodule
