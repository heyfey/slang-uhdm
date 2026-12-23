module dut(input logic a, b, output logic z);
  always_comb begin
    z = 1'b0;
    lbl: if (a) z = b;
  end
endmodule
