localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module top();
  parameter D = UM;
  for (genvar i = 0; i < D + 2; i++) begin : g
    leaf u();
  end
endmodule
