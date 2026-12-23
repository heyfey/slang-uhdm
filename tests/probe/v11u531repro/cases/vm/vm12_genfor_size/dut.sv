interface I; logic v; endinterface
module dut #(parameter int N = 2) (input logic a, output logic y);
  for (genvar g = 0; g < 2; g++) begin : gl
    I a1[N+g]();
  end
  assign y = a;
endmodule
