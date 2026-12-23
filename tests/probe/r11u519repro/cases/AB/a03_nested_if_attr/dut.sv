module dut(input logic a, b, output logic y);
  always_comb begin
    y = 0;
    if (a) (* keep *) begin
      y = b;
    end
  end
endmodule
