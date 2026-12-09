module dut(input logic [3:0] a, output logic [3:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      always_comb begin
        automatic logic t;
        t = a[2*i+j];
        x[2*i+j] = t;
      end
    end
  end
endmodule
