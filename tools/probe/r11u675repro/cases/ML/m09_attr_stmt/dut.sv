module dut(input logic a, output logic y);
  always_comb begin
    (* desc = "x \
y" *) y = a;
  end
endmodule
