// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a $unit parameter time literal compared in a 1ps module)
`timescale 1ps/1fs
parameter time UP = 4ns;
module top;
  logic a;
  initial begin
    if ($time > UP) a = 1;
    if ($time > 4ns) a = 0;
  end
endmodule
