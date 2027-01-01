typedef enum logic [4:0] {T_A = 5'b11111, T_B = 5'b00011} t_t;

module sub;
  parameter t_t P = T_A;
endmodule

module mid;
  parameter t_t X = T_A;
  sub #(.P(X)) u();
endmodule

module top;
  localparam t_t C = T_B;
  defparam m.X = C;
  mid m();
endmodule
