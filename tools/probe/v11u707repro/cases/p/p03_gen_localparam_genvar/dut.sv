module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
for (genvar i = 0; i < 3; i++) begin : g
  localparam s_t G = '{ E: 1'b1, M: {i == 1, i > 0, 3'b101} };
end
endmodule
