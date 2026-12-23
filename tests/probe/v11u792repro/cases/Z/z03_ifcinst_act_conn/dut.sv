interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module top;
  bif BUS();
  sub u(.a(1'b0), .b(y));
  slave DUT(.bus(BUS));
endmodule
