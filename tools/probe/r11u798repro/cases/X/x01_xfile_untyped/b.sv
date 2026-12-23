module GOOD(); endmodule
module BAD(); endmodule
module top();
  if (MAP == 16) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
