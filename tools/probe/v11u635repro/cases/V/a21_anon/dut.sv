package p;
struct packed { logic [3:0] a; logic b; } word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
