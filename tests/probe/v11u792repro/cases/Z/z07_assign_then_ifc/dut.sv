interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module top;
  assign z = 1'b0;
  bif BUS();
  slave DUT(.bus(BUS));
endmodule
