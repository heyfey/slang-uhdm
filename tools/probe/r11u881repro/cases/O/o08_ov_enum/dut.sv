module sub;
  typedef enum logic [4:0] {
    S_A = 5'b10101
  } e_t;
  parameter e_t P = S_A;
endmodule

module top;
  typedef enum logic [4:0] {
    T_A = 5'b11111,
    T_B = 5'd3,
    T_C = 7,
    T_D
  } t_t;
  parameter t_t CA = T_A;
  parameter t_t CB = T_B;
  parameter t_t CC = T_C;
  parameter t_t CD = T_D;
  sub #(.P(CA)) u0();
  sub #(.P(CB)) u1();
  sub #(.P(CC)) u2();
  sub #(.P(CD)) u3();
  sub #(.P(T_A)) u4();
endmodule
