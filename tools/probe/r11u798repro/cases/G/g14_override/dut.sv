localparam MAP = {16};
module GOOD(); endmodule
module BAD(); endmodule
module child #(parameter P = 0) ();
  if (P == 16) begin
    GOOD good();
  end else begin
    BAD bad();
  end
endmodule
module top();
  child #(.P(MAP)) u();
endmodule
