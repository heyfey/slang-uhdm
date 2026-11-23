typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;
module m(y);
output y;
parameter s_t P = 8'hA5;
assign y = P[1];
endmodule
