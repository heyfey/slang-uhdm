localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
localparam [7:0] RP = {2{4'h5}};
module top();
  parameter D = RP;
  if (D == 8'h55) begin : a
    leaf u();
  end
endmodule
