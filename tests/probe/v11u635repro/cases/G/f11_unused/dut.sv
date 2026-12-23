package p;
typedef logic [1:0] t;
typedef struct packed { t [1:0] a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  assign o = '0;
endmodule
