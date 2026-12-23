localparam [16:0] MAP = {2{4'h4}};
module GOOD(); endmodule
module top();
  parameter D = MAP;
  if (D == 68) begin
    GOOD good();
  end
endmodule
