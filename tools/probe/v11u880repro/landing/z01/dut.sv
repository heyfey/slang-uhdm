// landing 880 z01: conditional directives inside a line, active and inactive text beside them
`define ON
module dut (input a, input b, output y, output z, output w);
  wire t `ifdef ON = a & b `else = a | b `endif ;
  assign y = `ifdef OFF a `else b `endif ^ t;
  assign z = `ifndef OFF a & `endif b;
  `ifdef ON assign w = a; `endif
  wire u; `ifdef OFF wire never; `endif wire v;
  assign u = a, v = b;
endmodule
