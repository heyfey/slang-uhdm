package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module top(input logic [4:0] i);
  import p::word;
  always_comb word = i;
endmodule
