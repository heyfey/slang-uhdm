localparam [16:0] MAP = {16};
module GOOD(); endmodule
module BAD(); endmodule
module top();
  parameter D = MAP;
  if (D == 16) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
