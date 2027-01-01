typedef enum logic [4:0] {T_A = 3, T_B = 31} t_t;
module top;
  localparam t_t C = T_B;
  sub #(.P(C)) u();
endmodule

module sub #(parameter t_t P = T_A);
endmodule
