// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: wait and intra-assignment controls with time literals in a 10ns module)
`timescale 10ns/1ns
module top;
  logic a;
  initial begin
    wait ($time > 15ns);
    a <= #25ns 1;
    #0.5ns a = 0;
  end
endmodule
