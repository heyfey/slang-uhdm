module dut(input logic [3:0] a, output logic [3:0] y);
  logic [3:0] v;
  var logic u;
  always_comb begin v = a; u = a[0]; end
  assign y = v ^ {4{u}};
endmodule
