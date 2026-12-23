package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word [2];
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word[0];
endmodule
