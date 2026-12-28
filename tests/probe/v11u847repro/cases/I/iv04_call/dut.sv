interface ifc (input logic clk);
  logic r;
  logic [3:0] v;
  clocking cb @(posedge clk);
    input r;
    input v;
  endclocking
endinterface

module top (input logic clk, clk2, input logic e, f, input logic [3:0] w);
  ifc u (clk);
  logic q;
  initial begin
    @(clk iff $countones(w) == 1);
  end
endmodule
