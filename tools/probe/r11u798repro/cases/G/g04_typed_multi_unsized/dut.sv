localparam [16:0] MAP = {1'b1, 16};
module GOOD(); endmodule
module BAD(); endmodule
module top();
  parameter D = MAP;
  if (D != 0) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
