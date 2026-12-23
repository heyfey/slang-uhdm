module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [31:0] b, output logic yb);
  if (1) begin : g
    sub #(.T(logic [7:0])) u2 (.d(b), .y(yb));
  end
endmodule
