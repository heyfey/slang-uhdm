module child #(parameter int N = 2)(input logic [7:0] a, output logic [3:0] y);
  if (1) begin : g
    assign y = (N)'(a);
  end
endmodule
module top(input logic [7:0] a, output logic [3:0] y [5]);
  child #(.N(3)) u0(.a(a), .y(y[0]));
  child u1(.a(a), .y(y[1]));
  for (genvar i = 0; i < 3; i++) begin : l
    child #(.N(4)) u(.a(a), .y(y[2 + i]));
  end
endmodule
