localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module top();
  parameter D = MAP;
  parameter E = UM;
  if (D + E == 17'd17) begin : a
    leaf u();
  end
endmodule
