// v11u550 E/ea09_struct_member_target
module top(output logic [15:0] q);
  typedef struct packed { logic [7:0] f; logic [7:0] g; } st_t;
  enum {A = 1, B} e;
  st_t s;
  assign s.f = B;
  assign s.g = A;
  assign q = s;
endmodule
