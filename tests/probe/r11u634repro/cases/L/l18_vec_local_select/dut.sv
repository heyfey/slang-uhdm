module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      automatic logic [1:0] t;
      t = a;
      x[i] = t[i];
    end
  end
endmodule
