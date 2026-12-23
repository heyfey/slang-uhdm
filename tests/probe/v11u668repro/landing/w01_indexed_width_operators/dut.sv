module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(input logic [15:0] d, output logic [2:0] y, output logic [2:0] z);
  for (genvar i = 0; i < 3; i++) begin : g
    child u0(.a(d[i +: (5 - 1)]), .y(y[i]));
    child u1(.a(d[4*i +: (2 + 2)]), .y(z[i]));
  end
endmodule
