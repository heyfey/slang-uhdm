module top(output logic [7:0] o);
  typedef struct { logic [7:0] a; logic [7:0] b; } s_t;
  s_t m;
  assign m = '{default: 8'h5};
  assign o = m.a;
endmodule
