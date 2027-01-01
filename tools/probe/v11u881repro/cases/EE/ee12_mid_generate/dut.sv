typedef enum logic [4:0] {T_A = 5'b00011, T_B = 5'b11111} t_t;
module top;
  localparam t_t C = T_B;
  mid #(.X(C)) m();
endmodule

module mid #(parameter t_t X = T_A);
  if (1) begin : g
    sub #(.P(X)) u();
  end
endmodule

module sub #(parameter t_t P = T_A);
endmodule
