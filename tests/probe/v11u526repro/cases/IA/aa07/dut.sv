// ordered list, instance array inside a generate block, output and inout directions
module sub(input [1:0] a, output [1:0] y); assign y = ~a; endmodule
module top(input [7:0] a, output [7:0] y);
  for (genvar g = 0; g < 1; g++) begin : gb
    sub s [3:0] (a, y);
  end
endmodule
