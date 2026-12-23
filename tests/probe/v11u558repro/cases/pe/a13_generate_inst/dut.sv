module sub(.a({b, e}), .y(out[1]), i);
  input b, e, i;
  output [3:0] out;
  assign out = {4{i & b & e}};
endmodule
module top(input logic [1:0] x, input logic i, output logic [1:0] y);
  for (genvar k = 0; k < 2; k++) begin : g
    sub u(.a(x), .y(y[k]), .i(i));
  end
endmodule
