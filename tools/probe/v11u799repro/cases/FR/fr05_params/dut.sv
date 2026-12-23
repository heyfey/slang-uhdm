localparam [3:0] A = 4'd3;
localparam [3:0] B = 4'd5;
localparam [7:0] P = {A, B};
module top();
  parameter D = P;
endmodule
