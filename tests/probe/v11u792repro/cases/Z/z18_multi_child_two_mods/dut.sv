interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module mid;
  bif BUS();
  slave DUT(.bus(BUS));
  sub u(.a(1'b0), .b(y));
endmodule
module top;
  mid m0();
  mid m1();
  sub u(.a(1'b0), .b(q));
  bif B2();
  slave D2(.bus(B2));
endmodule
