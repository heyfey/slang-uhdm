module dut(input logic [3:0] a, output logic [3:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    if (1) begin : h
      always_comb begin
        automatic logic t;
        t = a[i];
        x[i] = t;
      end
    end
  end
  assign x[3:2] = a[3:2];
endmodule
