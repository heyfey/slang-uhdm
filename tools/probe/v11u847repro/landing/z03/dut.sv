interface cif(input logic clk);
  logic ready, valid;
  clocking cb @(posedge clk); input ready; output valid; endclocking
endinterface
module y03(input logic clk, clk2, a, b, rst);
  cif intf(clk);
  logic q, q2;
  always @(intf.cb iff intf.cb.ready) q <= a;
  always @(posedge clk iff (a && !rst)) q2 <= b;
  property p1; @(posedge clk) a |=> @(posedge clk2) b; endproperty
  assert property (p1);
  assert property (@(posedge clk) disable iff (rst) (a ##1 b));
endmodule
