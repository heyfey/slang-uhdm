module top(output logic [79:0] o);
  typedef struct packed { logic [15:0] a; logic [63:0] b; } s_t;
  s_t p;
  assign p = '{a: 16'h1234, b: 64'h5678_9abc_def0_1234};
  assign o = p;
endmodule
