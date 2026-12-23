// § connCastTsNamed551: control: a cast to a keyword type
module leaf (input logic [7:0] d, output logic [3:0] o);
  assign o = d[3:0];
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  leaf u (.d(byte'(i)), .o(o));
endmodule
