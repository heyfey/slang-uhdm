module sub(input logic a, output logic b);
  assign b = a;
endmodule
module dut(output logic x);
  int q[$];
  logic y;
  always_comb y = q.size[0];
  sub u(.a(y), .b(x));
endmodule
