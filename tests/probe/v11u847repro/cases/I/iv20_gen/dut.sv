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
  for (genvar i = 0; i < 2; i++) begin : g
    always @(clk iff w[i]) q <= e;
  end
endmodule
