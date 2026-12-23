// named parameter override with an ordered port list, and a named-port array beside it
module sub #(parameter W = 1) (input [W-1:0] a, output y); assign y = |a; endmodule
module top(input [7:0] a, output [3:0] y, output [1:0] z);
  sub #(.W(2)) s [3:0] (a, y);
  sub #(.W(4)) t [1:0] (.a(a), .y(z));
endmodule
