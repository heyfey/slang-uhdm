module sub(input logic a, b, output logic z);
  always_comb begin
    lbl: if (a) z = b; else z = 'h1;
  end
endmodule
module dut(input logic a, b, output logic z1, z2);
  sub u1(a, b, z1);
  sub u2(b, a, z2);
endmodule
