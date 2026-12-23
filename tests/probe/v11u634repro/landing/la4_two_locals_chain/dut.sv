module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      automatic logic t;
      automatic logic u;
      t = a[i];
      u = ~t;
      x[i] = u & t;
    end
  end
endmodule
