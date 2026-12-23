module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      automatic logic t;
      t = a[0];
      x[0] = t;
    end
  end
  assign x[1] = a[1];
endmodule
