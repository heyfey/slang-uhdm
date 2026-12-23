module dut(input logic [3:0] a, output logic [3:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    logic t;
    assign t = a[i];
    for (genvar j = 0; j < 2; j++) begin : h
      always_comb x[2*i+j] = t;
    end
  end
endmodule
