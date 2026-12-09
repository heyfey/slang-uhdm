module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      automatic int t;
      t = a[i];
      x[i] = t[0];
    end
  end
endmodule
