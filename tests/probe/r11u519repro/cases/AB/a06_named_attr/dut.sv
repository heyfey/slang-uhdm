module dut(input logic a, b, output logic y);
  always_comb (* xprop_off *) begin : blk
    y = a & b;
  end
endmodule
