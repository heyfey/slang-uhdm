localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module top();
  parameter D = MAP;
  if (D == 17'd3) begin : a
    leaf u();
  end
endmodule
