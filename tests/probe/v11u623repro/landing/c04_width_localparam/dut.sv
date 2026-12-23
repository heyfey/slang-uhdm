module sub #(parameter int P = 0) (input logic [3:0] x, input logic [3:0] z, output logic [3:0] y);
  assign y = x ^ z;
endmodule
module top  (input logic [31:0] a_i, output logic [3:0] o [2]);
  localparam int W = 4;
  for (genvar g = 0; g < 2; g++) begin : gg
    sub u(.x(a_i[g+1 +: W]), .z(4'd0), .y(o[g]));
  end
endmodule
