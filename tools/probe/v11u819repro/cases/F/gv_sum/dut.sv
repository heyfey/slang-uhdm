module dut #(parameter int PN = 2, parameter PU = 2, parameter logic [5:0] PL = 6'd1, parameter PS = 4'd1, parameter int signed PM = -2) (output logic o);
  for (genvar i = 0; i < 3; i++) begin : gf
    logic [63:0] w;
    assign w = 4'd1 << (i+1);
  end
endmodule
