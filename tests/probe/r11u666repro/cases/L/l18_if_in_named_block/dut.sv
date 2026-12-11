module dut(input logic a, b, output logic z);
  always_comb begin : blk
    lbl: if (a) z = b; else z = ~b;
  end
endmodule
