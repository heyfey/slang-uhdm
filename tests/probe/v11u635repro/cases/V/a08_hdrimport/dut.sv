package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module top import p::word; (output logic [4:0] o);
  assign o = word;
endmodule
