module dut(input logic a, b, output logic z);
  always_comb begin
    lbl: if (a) z = b; else if (b) z = a; else z = 1'b0;
  end
endmodule
