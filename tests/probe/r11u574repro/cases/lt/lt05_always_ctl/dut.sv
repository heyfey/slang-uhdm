module dut(input logic [3:0] a, output logic [3:0] f);
  let twice(v) = v + v;
  always_comb f = twice(a);
endmodule
