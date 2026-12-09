package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
wire st_t word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
