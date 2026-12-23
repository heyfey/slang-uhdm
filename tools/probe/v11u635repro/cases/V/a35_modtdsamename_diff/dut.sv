package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module top(output logic [4:0] o);
  typedef logic [4:0] st_t;
  import p::word;
  assign o = word;
endmodule
