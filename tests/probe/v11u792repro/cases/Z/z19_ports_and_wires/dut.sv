interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module top(input pi, output po);
  bif BUS();
  slave DUT(.bus(BUS));
  sub u(.a(pi), .b(y));
  assign po = y;
endmodule
