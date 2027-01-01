typedef enum logic [4:0] {T_A = 5'b00011, T_B = 5'b11111} t_t;
module top;
  localparam t_t C = T_B;
  defparam u.P = C;
  sub u();
endmodule

module sub #(parameter t_t P = T_A);
endmodule
