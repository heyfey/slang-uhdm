package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
package r;
typedef logic [7:0] unrelated_t;
endpackage
module top(output logic [4:0] o);
  import p::word;
  import r::*;
  assign o = word;
endmodule
