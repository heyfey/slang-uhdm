module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam logic [39:0] R = 40'h1000000000;
localparam s_t P = '{ E: 1'b1, M: {|R, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
