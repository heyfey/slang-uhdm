module dut(input logic [1:0] a, input logic c, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      x[i] = 1'b0;
      if (c) begin
        automatic logic t;
        t = a[i];
        x[i] = t;
      end
    end
  end
endmodule
