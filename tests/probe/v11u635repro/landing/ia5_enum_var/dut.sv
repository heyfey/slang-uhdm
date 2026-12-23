package p1;
  typedef enum logic [1:0] {A, B, C} st_t;
  st_t st;
endpackage
module top(output logic [1:0] o);
  import p1::st;
  assign o = st;
endmodule
