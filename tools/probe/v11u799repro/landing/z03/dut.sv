localparam AW = 12;
localparam DW = 4;
localparam [AW:0] BASE = {AW};
localparam [AW+DW:0] WIDE = {DW, AW};
module GOOD(); endmodule
module BAD(); endmodule
module inner #(parameter S = BASE) ();
  if (S == 13'b0000000001100) begin
    GOOD good();
  end
  else begin
    BAD bad();
  end
endmodule
module top();
  parameter D = BASE;
  localparam H = WIDE;
  if (D == 13'b0000000001100) begin
    GOOD good();
  end
  inner i0();
  inner #(.S(13'd1)) i1();
endmodule
