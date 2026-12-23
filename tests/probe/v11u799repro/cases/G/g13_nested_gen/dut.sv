localparam AW = 16;
localparam [AW:0] MAP = {AW};
localparam UM = {4'd1};
module leaf(); endmodule
module top();
  parameter D = MAP;
  for (genvar i = 0; i < 3; i++) begin : g
    if (D == 17'd16) begin : a
      leaf u();
    end
  end
endmodule
