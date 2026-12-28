package pk;
  typedef logic [5:0] six_t;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  typedef enum logic [2:0] { E0, E1, E2 } e_t;
endpackage
module y01 (input logic [7:0] a, output logic [7:0] o);
  pk::six_t s6;
  pk::pair_t pr;
  pk::e_t en;
  logic signed [9:0] sg;
  logic [1:0][3:0] pa;
  bit [2:0] b3;
  integer ig;
  wire [3:0] w4 = 8'hA5;
  wire [11:0] w12 = 8'hA5;
  wire signed [3:0] ws = 8'shF0;
  tri [2:0] t3 = 6'o57;
  assign s6 = 8'h7f;
  assign pr = 12'hABC;
  assign pr.lo = 8'h3C;
  assign sg = 4'hA;
  assign pa = 16'h1234;
  assign pa[0] = 8'h56;
  assign b3 = 8'b10110101;
  assign ig = 8'hFF;
  assign {o[7:4], o[3:0]} = 12'hFED;
  always_comb en = pk::e_t'(8'h02);
endmodule
