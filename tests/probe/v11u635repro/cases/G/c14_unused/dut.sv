package p;
typedef logic [3:0] t;
typedef struct packed { t a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  assign o = '0;
endmodule
