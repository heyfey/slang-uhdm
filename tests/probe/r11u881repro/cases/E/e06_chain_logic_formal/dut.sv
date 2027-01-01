module sub;
  parameter logic [4:0] P = '0;
endmodule

module top;
  typedef enum logic [4:0] {T_A = 5'b11111, T_B = 5'd3} t_t;
  parameter t_t CA = T_A;
  sub #(.P(CA)) u();
endmodule
