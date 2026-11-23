module m(y);
output [3:0] y;
parameter logic [1:0][3:0] P = 8'hA5;
localparam logic [1:0][3:0] Q = P;
assign y = Q[0];
endmodule
