module sub(input logic [3:0] x, output logic [3:0] y);
  assign y = x;
endmodule
module top(input logic [15:0] a_i, output logic [3:0] o [2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    sub u(.x(a_i[(g&1)*4 +: 4]), .y(o[g]));
  end
endmodule
