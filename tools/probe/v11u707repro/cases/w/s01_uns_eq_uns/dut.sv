module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam bit [2:0] V = 3'b101;
localparam logic PX = 1'bx;
localparam logic [63:0] W64 = 64'h1000_0000_0000_0000;
localparam logic [64:0] W65 = 65'h1_0000_0000_0000_0000;
localparam logic [63:0] Q64 = 64'h1000_0000_0000_0000;
localparam logic [64:0] Q65 = 65'h0_1000_0000_0000_0000;
localparam logic signed [3:0] SN = -4'sd8;
localparam logic [3:0] UN = 4'b1000;
localparam logic signed [3:0] SP = 4'sd3;
localparam s_t P = '{ E: 1'b1, M: {4'b1000 == 4'b1000, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
