localparam MAP = {2{4'h4}};
module GOOD(); endmodule
module BAD(); endmodule
module top();
  parameter D = MAP;
  if (D == 68) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
