module dut(input logic a, output logic y, output logic z);
  var logic v;
  var bit b;
  always_comb begin v = ~a; b = a; end
  assign y = v;
  assign z = b;
endmodule
