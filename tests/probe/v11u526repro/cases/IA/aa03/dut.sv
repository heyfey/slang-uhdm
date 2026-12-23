// ordered list, actuals named with capitals, digits and underscores
module sub(input [1:0] A_in, output Y1); assign Y1 = &A_in; endmodule
module top(input [7:0] Data_In2, output [3:0] Out_Y);
  sub s [3:0] (Data_In2, Out_Y);
endmodule
