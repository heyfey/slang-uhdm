module c(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      automatic logic t;
      t = a[i];
      x[i] = t;
    end
  end
endmodule
module dut(input logic [1:0] a, output logic [3:0] x);
  for (genvar k = 0; k < 2; k++) begin : p
    c u(a, x[2*k +: 2]);
  end
endmodule
