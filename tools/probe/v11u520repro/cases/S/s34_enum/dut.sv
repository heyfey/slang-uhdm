typedef enum logic [1:0] {A, B, C} e_t;
module m(y);
output y;
parameter e_t P = C;
assign y = P[1];
endmodule
