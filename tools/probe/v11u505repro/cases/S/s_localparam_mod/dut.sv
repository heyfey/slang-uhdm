// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a module localparam time literal compared in a 1ps module)
`timescale 1ps/1fs
module top;
  localparam time LP = 4ns;
  logic a;
  initial begin
    if ($time > LP) a = 1;
  end
endmodule
