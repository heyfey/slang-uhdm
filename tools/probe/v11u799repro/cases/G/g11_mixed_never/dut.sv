localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
localparam NV = {4'd1, 5};
module top();
  parameter D = MAP;
  parameter E = NV;
  if (D == 17'd16 && E == 9'd0) begin : a
    leaf u();
  end
endmodule
