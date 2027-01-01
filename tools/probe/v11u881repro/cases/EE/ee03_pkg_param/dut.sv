package pk;
  typedef enum logic [4:0] {T_A = 5'b00011, T_B = 5'b11111} t_t;
  parameter t_t PC = T_B;
endpackage
import pk::*;
module top;
  localparam t_t C = pk::PC;
  sub #(.P(C)) u();
endmodule

module sub #(parameter t_t P = T_A);
endmodule
