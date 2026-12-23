module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (output logic [3:0] y);
  for (genvar i = 0; i < 4; i++) begin : g
    sub u (.a(i[0 +: 2]), .y(y[i]));
  end
endmodule
