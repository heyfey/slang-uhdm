interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module top;
  sub u(.a(1'b0), .b(y));
  wire d;
  bif BUS();
  slave DUT(.bus(BUS));
  sub u2(.a(d), .b());
endmodule
