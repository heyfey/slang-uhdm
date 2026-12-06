interface bus #(parameter int W = 4)(input logic clk);
  logic [W-1:0] d;
  function automatic int get(); return int'(d); endfunction
  modport m(input clk, output d, import get);
  modport s(input clk, input d, import get);
endinterface
module subm(bus.m p);
  assign p.d = '0;
endmodule
module top(input logic clk);
  bus #(.W(6)) i1(.clk(clk));
  bus #(.W(8)) i2(.clk(clk));
  subm u1(.p(i1));
  subm u2(.p(i2));
endmodule
