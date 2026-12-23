module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module topb (input logic [31:0] b, output logic yb);
  sub #(.T(logic [7:0])) u (.d(b), .y(yb));
endmodule
module topa (input logic [15:0] a, output logic ya);
  sub u (.d(a), .y(ya));
endmodule
