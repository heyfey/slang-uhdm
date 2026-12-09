package p;
typedef logic [4:0] st_t;
st_t word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
