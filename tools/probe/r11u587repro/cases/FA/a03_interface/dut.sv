interface ifc #(parameter type T = logic [3:0]);
  T [3:0] d;
  logic y;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endinterface
module dut (output logic y);
  ifc u();
  assign y = u.y;
endmodule
