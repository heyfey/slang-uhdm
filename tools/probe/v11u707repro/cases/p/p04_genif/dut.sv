module top #(parameter bit C = 1'b1) ();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
if (C) begin : gi
  localparam s_t G = '{ E: 1'b1, M: {A || C, A && C, 3'b101} };
end
endmodule
