package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module top(output logic [3:0] o);
  import p::word;
  assign o = word.a;
endmodule
