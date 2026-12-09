package p;
typedef enum logic [1:0] {A, B, C} st_t;
st_t word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
