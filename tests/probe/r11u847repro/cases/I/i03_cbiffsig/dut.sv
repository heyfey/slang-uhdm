interface ifc (input logic clk);
  logic r;
  clocking cb @(posedge clk);
    input r;
  endclocking
endinterface

module top (input logic clk, input logic e);
  ifc u (clk);
  initial begin
    @(u.cb iff e);
  end
endmodule
