package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word = '{a: 4'h3, b: 1'b1};
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
