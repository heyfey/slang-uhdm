// pass 564 grid A a14_alwaysvar: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [5:0] y);
  always_comb begin
    automatic type(a) t;
    t = a;
    y = t;
  end
endmodule
