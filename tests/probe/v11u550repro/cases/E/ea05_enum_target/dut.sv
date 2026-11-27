// v11u550 E/ea05_enum_target
module top(output logic [31:0] q);
  typedef enum {A = 5, B} e_t;
  e_t o;
  assign o = B;
  assign q = o;
endmodule
