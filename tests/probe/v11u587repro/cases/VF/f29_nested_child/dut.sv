module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module mid #(parameter type U = logic [3:0]) (input U [3:0] d, output logic y);
  sub #(.T(U)) s (.d(d), .y(y));
endmodule
module dut (input logic [31:0] b, output logic yb);
  mid #(.U(logic [7:0])) m (.d(b), .y(yb));
endmodule
