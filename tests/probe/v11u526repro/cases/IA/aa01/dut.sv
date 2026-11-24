// ordered list, scalar actual broadcast to every element, vector actual sliced
module sub(input en, input [1:0] a, output y); assign y = en & ^a; endmodule
module top(input en, input [7:0] a, output [3:0] y);
  sub s [3:0] (en, a, y);
endmodule
