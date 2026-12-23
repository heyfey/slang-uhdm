module inner(input logic [15:0] a, output logic [7:0] y);
  assign y = a[7:0];
endmodule
module top(input logic [7:0] r1, input logic [7:0] r2, output logic [7:0] y [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    inner u({r2, r1}, y[i]);
  end
endmodule
