// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: second unit with tiny fractions in a 1ps module)
`timescale 1ps/1fs
module top;
  logic a;
  initial begin
    if ($time > 0.000001s) a = 1'b0;
    if ($time > 0.000000001s) a = 1'b1;
    if ($time > 0.5s) a = 1'b0;
    if ($time > 0.001ms) a = 1'b1;
    if ($time > 0.000001ms) a = 1'b0;
    if ($time > 0.0001us) a = 1'b1;
  end
endmodule
