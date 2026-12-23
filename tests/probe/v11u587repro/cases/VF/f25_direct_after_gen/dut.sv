module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [31:0] b, input logic [15:0] a, output logic [1:0] yb);
  if (1) begin : g
    sub #(.T(logic [7:0])) ug (.d(b), .y(yb[0]));
  end
  sub ud (.d(a), .y(yb[1]));
endmodule
