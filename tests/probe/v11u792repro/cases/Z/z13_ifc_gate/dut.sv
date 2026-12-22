interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module top;
  bif BUS();
  slave DUT(.bus(BUS));
  and g(o, 1'b0, 1'b1);
endmodule
