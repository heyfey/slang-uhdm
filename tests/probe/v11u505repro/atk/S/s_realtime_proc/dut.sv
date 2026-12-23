// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: realtime and time variables assigned procedurally in a 1ps module)
`timescale 1ps/1fs
module top;
  realtime r; time t;
  initial begin
    r = 1.5ns; t = 2.5ns; r = r + 0.5ns;
    if ($realtime > r) t = 9200s;
  end
endmodule
