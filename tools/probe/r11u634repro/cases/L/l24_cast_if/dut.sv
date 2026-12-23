module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      x[0] = 1'(a >> 0);
    end
  end
  assign x[1] = a[1];
endmodule
