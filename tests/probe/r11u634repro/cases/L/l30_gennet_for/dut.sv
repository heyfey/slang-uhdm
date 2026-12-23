module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    wire t = a[i];
    always_comb x[i] = t;
  end
endmodule
