package p;
typedef union packed { logic [4:0] a; logic [4:0] b; } st_t;
st_t word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
