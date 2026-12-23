module dut(input logic [2:0] a, b, output logic [2:0] z);
  for (genvar k = 0; k < 3; k++) begin : g
    always_comb begin
      lbl: if (a[k]) z[k] = b[k]; else z[k] = 4'hF;
    end
  end
endmodule
