module sub #(parameter int P = 0) (input logic [3:0] x, input logic [3:0] z, output logic [3:0] y);
  assign y = x ^ z;
endmodule
module top  (input logic [31:0] a_i, output logic [3:0] o [2]);
  logic [3:0] t [2];
  for (genvar g = 0; g < 2; g++) begin : gg
    sub u(.x(a_i[g+1 +: 4]), .z(4'd0), .y(t[g])); sub v(.x(a_i[g*4 +: 4]), .z(t[g]), .y(o[g]));
  end
endmodule
