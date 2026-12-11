module dut(input logic [3:0] a, input logic b, output logic [3:0] z);
  always_comb begin
    lbl: if (a == 'hA) z = 'h3; else z = 4'h5;
  end
endmodule
