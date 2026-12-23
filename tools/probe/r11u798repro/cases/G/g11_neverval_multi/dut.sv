localparam MAP = {1'b1, 16};
localparam B = MAP + 1;
module GOOD(); endmodule
module BAD(); endmodule
module top();
  parameter D = B;
  if (D == 17) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
