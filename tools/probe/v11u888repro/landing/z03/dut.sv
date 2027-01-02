// landing 888 z03: variables declared in generate blocks and in an interface, with and without an initializer
interface bus_if (input clk);
  logic [3:0] d = 4'h3;
  time        stamp = 0;
  string      name;
  integer     cnt = 2;
endinterface
module dut #(parameter N = 2) (input clk, input [3:0] a, output [3:0] o);
  bus_if bi (.clk(clk));
  generate
    begin : blk
      string  label;
      integer gi = 4;
      time    gt = 1;
      logic [3:0] gv = 4'h9;
    end
    if (N > 1) begin : cond
      real    gr = 1.0;
      logic [3:0] cv;
    end
    for (genvar g = 0; g < N; g++) begin : loop
      integer li = g;
      logic [3:0] lv = 4'h1;
    end
  endgenerate
  assign o = a ^ blk.gv;
endmodule
