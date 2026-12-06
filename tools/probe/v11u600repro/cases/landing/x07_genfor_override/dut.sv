interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module subt(bus p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  for (genvar g = 0; g < 2; g++) begin : G
    bus #(.W(g + 2)) i(.clk(clk));
    subt u(.p(i));
  end
endmodule
