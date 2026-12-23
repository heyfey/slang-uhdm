module top(input logic [1:0] a, output logic [1:0] y);
  for (genvar i = 1; i < 3; i++) begin : g
    bit [i:0] m [2];
    assign y[i-1] = ^m[a[0]];
  end
endmodule
