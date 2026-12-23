interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  modport m(input clk, output d);
  modport s(input clk, input d);
endinterface
module subt(bus p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  bus i1(.clk(clk));
  defparam i1.W = 6;
  bus #(.W(8)) i2(.clk(clk));
  subt u1(.p(i1));
  subt u2(.p(i2));
endmodule
