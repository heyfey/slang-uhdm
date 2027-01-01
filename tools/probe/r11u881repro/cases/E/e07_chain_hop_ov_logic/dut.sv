module sub;
  parameter logic [4:0] P = '0;
endmodule

module mid;
  typedef enum logic [4:0] {M_A = 5'b10101} m_t;
  parameter m_t X = M_A;
  sub #(.P(X)) u();
endmodule

module top;
  typedef enum logic [4:0] {T_A = 5'b11111} t_t;
  parameter t_t C = T_A;
  mid #(.X(C)) m();
endmodule
