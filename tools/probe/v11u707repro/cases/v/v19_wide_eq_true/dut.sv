module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam bit [2:0] V = 3'b101;
localparam logic [3:0] N = 4'b1000;
localparam logic signed [3:0] SN = -4'sd8;
localparam int I = -1;
localparam int SI = -5;
localparam logic [71:0] W = 72'h1_0000_0000_0000_0001;
localparam logic [71:0] W2 = 72'h10_0000_0000_0000_0000;
localparam bit signed [0:0] SB = 1'sb1;
localparam s_t P = '{ E: 1'b1, M: {W == 72'h1_0000_0000_0000_0001, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
