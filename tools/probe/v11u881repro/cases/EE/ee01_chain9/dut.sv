typedef enum logic [4:0] {T_A = 5'b00011, T_B = 5'b11111} t_t;
module top;
  localparam t_t C1 = C2;
  localparam t_t C2 = C3;
  localparam t_t C3 = C4;
  localparam t_t C4 = C5;
  localparam t_t C5 = C6;
  localparam t_t C6 = C7;
  localparam t_t C7 = C8;
  localparam t_t C8 = C9;
  localparam t_t C9 = C10;
  localparam t_t C10 = T_B;
  sub #(.P(C1)) u();
endmodule

module sub #(parameter t_t P = T_A);
endmodule
