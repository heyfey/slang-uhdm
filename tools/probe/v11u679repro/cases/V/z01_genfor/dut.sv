module dut(input wire a, b, input wire [2:0] v, output wire [2:0] o, output wire p);
  for (genvar n = 0; n < 3; n++) begin : gl and g(o[n], v[n] & a, ~b); end
endmodule
