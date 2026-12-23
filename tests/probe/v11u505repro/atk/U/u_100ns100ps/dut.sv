// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: units, fractions, underscores, leading zeros, half rounding under 100ns/100ps)
`timescale 100ns/100ps
module top;
  logic a;
  initial begin
    if ($time > 1s) a = 1'b0;
    if ($time > 1.5s) a = 1'b1;
    if ($time > 3ms) a = 1'b0;
    if ($time > 0.25ms) a = 1'b1;
    if ($time > 7us) a = 1'b0;
    if ($time > 2.5us) a = 1'b1;
    if ($time > 1ns) a = 1'b0;
    if ($time > 1.5ns) a = 1'b1;
    if ($time > 2.5ns) a = 1'b0;
    if ($time > 0.5ns) a = 1'b1;
    if ($time > 0.49ns) a = 1'b0;
    if ($time > 3ps) a = 1'b1;
    if ($time > 2.5ps) a = 1'b0;
    if ($time > 1.0005ns) a = 1'b1;
    if ($time > 5fs) a = 1'b0;
    if ($time > 0.5fs) a = 1'b1;
    if ($time > 1_0.2_5ns) a = 1'b0;
    if ($time > 01ns) a = 1'b1;
    if ($time > 00.5ns) a = 1'b0;
    if ($time > 007ps) a = 1'b1;
    if ($time > 0.3ns) a = 1'b0;
    if ($time > 0.7ns) a = 1'b1;
    if ($time > 1.15ns) a = 1'b0;
    if ($time > 1.25ns) a = 1'b1;
    if ($time > 1.35ns) a = 1'b0;
    if ($time > 10.5ns) a = 1'b1;
    if ($time > 15ns) a = 1'b0;
    if ($time > 25ns) a = 1'b1;
    if ($time > 35ns) a = 1'b0;
    if ($time > 9000s) a = 1'b1;
    if ($time > 1_000_000fs) a = 1'b0;
    if ($time > 3.5ps) a = 1'b1;
    if ($time > 4.5ps) a = 1'b0;
    if ($time > 0.0005ps) a = 1'b1;
  end
endmodule
