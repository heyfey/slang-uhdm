interface ifc (input logic clk);
  logic r;
  clocking cb @(posedge clk);
    input r;
  endclocking
endinterface

module top (input logic clk);
  ifc u (clk);
  initial begin
    @(u.cb iff u.cb.r);
  end
endmodule
