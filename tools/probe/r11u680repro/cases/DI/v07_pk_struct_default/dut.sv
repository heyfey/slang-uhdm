module top(output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t ini = '{default: 4'h5};
  assign o = ini;
endmodule
