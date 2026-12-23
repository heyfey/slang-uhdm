// § timeLitScaled505 § timeLitModuleUnit505 (v11u505 attack: function and task of a 1ps module, local time vars assigned procedurally)
`timescale 1ps/1fs
module top;
  logic a;
  task automatic tk(); time t; t = 2.5ns; #1.5ns; t = t + 3.3ps; endtask
  function automatic time f(); time t; t = 1.5ns; return t + 9200s; endfunction
  initial begin
    if ($time > 1s) a = 1'b0;
    if ($time > 1ms) a = 1'b1;
    if ($time > 1.5ns) a = 1'b0;
    if ($time > 2.5ps) a = 1'b1;
    if ($time > 1ns) a = 1'b0;
    if ($time > 0.5ns) a = 1'b1;
    if ($time > 7fs) a = 1'b0;
    if ($time > 3.3ps) a = 1'b1;
    if ($time > 15ns) a = 1'b0;
    if ($time > 25ns) a = 1'b1;
  end
endmodule
