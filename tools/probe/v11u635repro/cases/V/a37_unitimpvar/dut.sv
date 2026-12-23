package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
import p::word;
module top(output logic [4:0] o);
  assign o = word;
endmodule
