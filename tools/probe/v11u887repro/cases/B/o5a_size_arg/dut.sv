module top();
  logic [3:0] y [1:0];
  localparam n = $size(y, (1+1));
endmodule
