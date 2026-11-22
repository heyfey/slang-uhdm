// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: a time literal passed through two macro levels inside a 1ps module)
`timescale 1ps/1fs
`define IN(t) ($time > t)
`define OUT(t) if (`IN(t)) a = 1;
module top;
  logic a;
  initial begin
    `OUT(2.5ns)
    `OUT(9200s)
  end
endmodule
