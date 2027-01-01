typedef enum logic [4:0] {T_A = 5'b11111, T_B = 5'b00011} t_t;

module sub;
  parameter t_t P = T_A;
endmodule

module top;
  defparam u.P = T_B;
  sub u();
endmodule
