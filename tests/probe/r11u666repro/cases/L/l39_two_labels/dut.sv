module dut(input logic a, b, output logic y, z);
  always_comb begin
    l1: y = a;
    l2: if (a) z = b; else z = ~b;
  end
endmodule
