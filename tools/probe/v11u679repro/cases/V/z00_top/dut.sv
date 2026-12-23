module dut(input wire a, b, input wire [2:0] v, output wire [2:0] o, output wire p);
  and g(p, v[0] & a, ~b);
endmodule
