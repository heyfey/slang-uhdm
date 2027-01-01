package pk;
  typedef enum logic [4:0] {T_A = 5'b00011, T_B = 5'b11111} t_t;
endpackage
import pk::*;
module top;
  localparam t_t C = pk::T_B;
  sub #(.P(C)) u();
endmodule

module sub #(parameter t_t P = T_A);
endmodule
