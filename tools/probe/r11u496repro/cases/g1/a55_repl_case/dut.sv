package p1;
  parameter logic [7:0] P = {4{2'b10}};
  parameter logic [7:0] Q = {4'h1, 4'h2};
endpackage
module dut (input logic [7:0] x, output logic [3:0] y);
  import p1::*;
  always_comb begin
    y = 4'd0;
    case (x)
      p1::P: y = 4'd1;
      Q: y = 4'd3;
      p1::Q: y = 4'd4;
      P: y = 4'd5;
      default: y = 4'd7;
    endcase
  end
endmodule
