module top();
  localparam D = 4;
  localparam m = 2;
  wire [3:0] u;
  assign u = {D{1'b1}} >> (m - 1);
endmodule
