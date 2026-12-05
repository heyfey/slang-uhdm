module dut (input logic a, output logic y);
  reg signed [7:0] v;
  assign v = {8{a}};
  always_comb begin
    y = 1'b0;
    foreach (v[i]) y = y ^ v[i];
  end
endmodule
