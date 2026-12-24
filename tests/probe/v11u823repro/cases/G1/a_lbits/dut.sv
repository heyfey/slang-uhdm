package pk;
  parameter int W = 6;
endpackage
typedef logic [4:0] w_t;
typedef struct packed { logic [2:0] a; bit b; } s_t;
typedef enum logic [1:0] {A0, A1} e_t;
class C;
  localparam A = $bits(logic [$bits(byte)-1:0]);
endclass
module test;
endmodule
