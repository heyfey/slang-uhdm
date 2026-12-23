package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
parameter st_t INIT = '0;
endpackage
module top(output logic [4:0] o);
  import p::word;
  import p::INIT;
  assign o = word ^ INIT;
endmodule
