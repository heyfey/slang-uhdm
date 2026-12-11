module dut(input logic a, b, output logic z);
  always_comb begin
    lbl: unique if (a) z = b; else z = ~b;
  end
endmodule
