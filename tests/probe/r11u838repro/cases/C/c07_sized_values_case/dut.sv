module top(input logic [1:0] in, output enum logic [3:0] {SA = 4'd1, SB = 4'd2} st);
  always @(*) begin
    case (in)
      2'b00: st = SA;
      default: st = SB;
    endcase
  end
endmodule
