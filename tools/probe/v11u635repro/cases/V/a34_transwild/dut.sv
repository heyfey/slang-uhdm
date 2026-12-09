package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
package p2;
import p::*;
logic dummy;
endpackage
module top(output logic [4:0] o);
  import p::word;
  import p2::*;
  assign o = word;
endmodule
