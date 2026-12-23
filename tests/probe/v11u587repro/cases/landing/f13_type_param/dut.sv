module leaf #(parameter type T = logic [7:0]) (input T [3:0] d, output logic [7:0] y);
  always_comb begin
    y = '0;
    foreach (d[i]) y ^= d[i][7:0];
  end
endmodule
module dut(input logic [3:0][15:0] d, output logic [7:0] y);
  leaf #(.T(logic [15:0])) u (.d(d), .y(y));
endmodule
