module top;
  localparam int K = 30;
  typedef enum logic [4:0] {T_A = 5'b00011, T_B = K + 1} t_t;
  sub #(.P(T_B)) u();
endmodule

module sub #(parameter logic [4:0] P = 0);
endmodule
