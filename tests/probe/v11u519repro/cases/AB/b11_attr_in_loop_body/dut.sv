module dut(input logic [3:0] a, output logic [3:0] y);
  always_comb begin
    for (int i = 0; i < 4; i++) (* lp *) begin
      y[i] = ~a[i];
    end
  end
endmodule
