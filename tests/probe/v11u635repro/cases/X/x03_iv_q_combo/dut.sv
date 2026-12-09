package p0;
typedef logic [3:0] t;
endpackage
package p;
typedef struct packed { p0::t [1:0] m; logic b; } st_t;
st_t word;
endpackage
module top(output logic [8:0] o);
  import p::word;
  assign o = word;
endmodule
