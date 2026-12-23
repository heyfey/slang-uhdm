module top(output logic [47:0] o);
  typedef struct packed { logic [15:0] a; logic [31:0] b; } s_t;
  s_t p;
  assign p = '{a: 16'h1234, b: 32'h5678_9abc};
  assign o = p;
endmodule
