interface bus #(parameter type T = logic [3:0]);
  T [3:0] data;
endinterface
module dut (bus b, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (b.data[i]) y = y ^ b.data[i][0];
  end
endmodule
module top (output logic y);
  bus u();
  dut d (.b(u), .y(y));
endmodule
