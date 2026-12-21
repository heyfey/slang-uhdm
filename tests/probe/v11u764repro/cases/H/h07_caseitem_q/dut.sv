package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic [3:0] a, output logic o);
  always_comb begin
    case (a)
      pk::SD: o = 1'b1;
      pk::SO: o = 1'b0;
      default: o = 1'b0;
    endcase
  end
endmodule
