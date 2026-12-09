package p;
typedef struct packed { logic [3:0] hi; logic lo; } Word_T;
Word_T word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
