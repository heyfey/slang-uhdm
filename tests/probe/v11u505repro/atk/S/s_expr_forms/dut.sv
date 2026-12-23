// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: time literals in ternary, arithmetic, case items and $time subtraction (1ps))
`timescale 1ps/1fs
module top;
  logic a; time t;
  initial begin
    t = a ? 1ns : 2.5ns;
    t = ($time - 1ns) * 2;
    case ($time)
      5ns: a = 1;
      1.5ns, 2.5ns: a = 0;
    endcase
    if (($time >= 1ns) && ($time <= 2.1ms)) a = 1;
  end
endmodule
