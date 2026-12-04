// § specparamIsLocalparam562 (verifier v11u562)
// setuphold, width, period, hold, recovery limits
module top(input clk, d, rst);
  reg notif;
  specify
    specparam ts = 1, th = 2, tw = 3, tp = 10;
    $setuphold(posedge clk, d, ts, th, notif);
    $width(posedge clk, tw);
    $period(posedge clk, tp);
    $hold(posedge clk, d, th);
    $recovery(posedge rst, posedge clk, ts);
  endspecify
endmodule
