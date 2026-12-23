module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [15:0] a, input logic [31:0] b, output logic ya, output logic yb);
  sub u1 (.d(a), .y(ya));
  sub #(.T(logic [7:0])) u2 (.d(b), .y(yb));
endmodule
