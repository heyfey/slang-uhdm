module dut(input logic a, b, output logic y);
  always_comb lbl : (* xprop_off *) begin
    y = a ^ b;
  end
endmodule
