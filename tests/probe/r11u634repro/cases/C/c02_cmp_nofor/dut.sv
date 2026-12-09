module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb x[0] = (32'(a) == 1);
  end
  assign x[1] = a[1];
endmodule
