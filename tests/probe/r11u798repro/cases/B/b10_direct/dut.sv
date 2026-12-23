localparam [16:0] MAP = {16};
module GOOD(); endmodule
module top();
  if (MAP == 16) begin
    GOOD good();
  end
endmodule
