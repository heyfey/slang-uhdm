typedef enum logic [4:0] {T_A, T_B, T_C} t_t;
module top;
  localparam t_t C = T_C;
  sub #(.P(C)) u();
endmodule

module sub #(parameter t_t P = T_A);
endmodule
