primitive mux_p (output o, input a, input b, input s);
  table
    0 ? 0 : 0;
    1 ? 0 : 1;
    ? 0 1 : 0;
    ? 1 1 : 1;
  endtable
endprimitive
module kid (input logic [1:0] x, input logic y, output logic z);
endmodule
module dut (input logic a, input logic b, input logic s, output logic o, output logic p);
  mux_p m (o, a, b, s);
  kid u ({a, b}, s, p);
endmodule
