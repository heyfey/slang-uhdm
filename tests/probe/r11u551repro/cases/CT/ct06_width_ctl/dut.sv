// § connCastTsNamed551: control: a width cast (unnamed typespec reference)
module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module dut (input logic [7:0] i, output logic [3:0] o);
  leaf u (.d(4'(i)), .o(o));
endmodule
