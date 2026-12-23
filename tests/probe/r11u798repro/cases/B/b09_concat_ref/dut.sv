localparam AW = 16;
localparam [AW:0] MAP = {AW};
module GOOD(); endmodule
module top();
  parameter D = MAP;
  if (D == 16) begin
    GOOD good();
  end
endmodule
