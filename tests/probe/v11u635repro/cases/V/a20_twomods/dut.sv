package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module m2(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
module top(output logic [4:0] o, output logic [4:0] o2);
  import p::word;
  assign o = word;
  m2 u(.o(o2));
endmodule
