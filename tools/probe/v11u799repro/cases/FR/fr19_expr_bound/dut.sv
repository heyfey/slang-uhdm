localparam W = 8;
localparam [W-1:0] P = {4'd3, 4'd5};
module top();
  parameter D = P;
endmodule
