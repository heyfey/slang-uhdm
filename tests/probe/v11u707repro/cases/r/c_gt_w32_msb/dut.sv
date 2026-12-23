module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam logic [31:0] R = 32'h8000_0000;
localparam s_t P = '{ E: 1'b1, M: {R > 32'h1, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
