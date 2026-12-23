module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  always_comb begin
    case (s)
      2'd0: o = $bits(3'b0);
      default: o = 8'h0;
    endcase
  end
endmodule
