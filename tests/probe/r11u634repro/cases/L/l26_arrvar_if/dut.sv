module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    logic t [2];
    always_comb begin
      t[0] = a[0];
      t[1] = t[0];
    end
    assign x[0] = t[1];
  end
  assign x[1] = a[1];
endmodule
