typedef enum logic [4:0] {T_A = 5'b00011, T_B = 5'b11111} t_t;
module top;
  localparam logic [4:0] C = 5'b11111;
  localparam logic [4:0] D = C;
  sub #(.P(D)) u();
endmodule

module sub #(parameter logic [4:0] P = 0);
endmodule
