interface bus;
  logic d;
endinterface
module sub((* k = "v" *) bus b, output logic y);
  assign y = b.d;
endmodule
module top(output logic y);
  bus bb();
  sub u(.b(bb), .y(y));
endmodule
