program p(input logic clk, input logic i, output logic o);
clocking cb @(posedge clk);
  input i;
endclocking
assign o = i;
endprogram
module top;
logic clk, a, b;
p u(clk, a, b);
endmodule
