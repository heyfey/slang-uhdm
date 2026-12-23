package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
st_t word2;
endpackage
module top(output logic [4:0] o);
  import p::word;
  import p::word2;
  assign o = word ^ word2;
endmodule
