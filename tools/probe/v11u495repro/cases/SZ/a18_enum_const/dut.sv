module a18_enum_const ();
  typedef enum int {E0, E1, E2, E3} e_t;
  logic [3:0] a [E3];
  logic [3:0] b [E2 + 1];
  wire  [3:0] w [E2];
endmodule
