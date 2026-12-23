localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module top();
  if (MAP == 17'd16) begin : a
    leaf u();
  end
endmodule
