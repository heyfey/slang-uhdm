// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: literals past 64 bits of femtoseconds under 1ns/1ps)
`timescale 1ns/1ps
module top;
  logic a;
  initial begin
    if ($time > 20000s) a = 1'b0;
    if ($time > 18446744073709551616ns) a = 1'b1;
    if ($time > 9223372036854775807fs) a = 1'b0;
    if ($time > 9223372036854775808fs) a = 1'b1;
  end
endmodule
