`timescale 1us/1ns
module ma;
  logic a;
  initial begin
    if ($time > 1s) a = 1;
    if ($time > 1.5ns) a = 0;
    if ($time > 2.5ps) a = 1;
    if ($time > 15ns) a = 0;
    if ($time > 7fs) a = 1;
  end
 endmodule
`timescale 10ps/1fs
