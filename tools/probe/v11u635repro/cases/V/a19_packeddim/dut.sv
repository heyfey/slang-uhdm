package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t [1:0] word;
endpackage
module top(output logic [9:0] o);
  import p::word;
  assign o = word;
endmodule
