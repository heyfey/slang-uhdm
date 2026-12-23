module dut #(parameter N = 1) (input logic a, b, output logic y);
  if (N == 1) begin : g
    always_comb (* keep *) begin
      y = a | b;
    end
  end else begin : h
    assign y = a;
  end
endmodule
