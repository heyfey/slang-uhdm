module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (input logic [7:0] a, input logic [1:0] b, output logic [2:0] y);
  for (genvar i = 1; i < 3; i++) begin : g
    sub u (.a(b ^ a[i +: (3 - 1)]), .y(y[i]));
  end
endmodule
