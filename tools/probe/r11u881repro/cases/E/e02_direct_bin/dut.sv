module sub;
  typedef enum logic [4:0] {S_A = 5'b10101} e_t;
  parameter e_t P = S_A;
endmodule

module top;
  typedef enum logic [4:0] {T_A = 5'b11111, T_B = 5'd3} t_t;
  parameter t_t CA = T_A;
  sub #(.P(T_A)) u();
endmodule
