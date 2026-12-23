module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit B = 1'b1;
for (genvar i = 0; i < 3; i++) begin : g
  localparam bit A = i[0];
  localparam s_t P = '{ E: 1'b1, M: {A && B, A || B, 1'b1, 1'b1} };
end
if (B) begin : gi
  localparam s_t P = '{ E: 1'b1, M: {B && B, !B, 1'b1, 1'b1} };
end
endmodule
