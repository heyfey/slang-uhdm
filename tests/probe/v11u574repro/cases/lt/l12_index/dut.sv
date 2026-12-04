module dut(input logic [1:0] a, input logic [7:0] v, output logic y);
  let twice(x) = x + x;
  assign y = v[twice(a)] & v[0];
endmodule
