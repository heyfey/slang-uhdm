package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
import p::st_t;
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
