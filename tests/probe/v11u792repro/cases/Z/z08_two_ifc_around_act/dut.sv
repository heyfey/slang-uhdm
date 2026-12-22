interface bif;
  logic clk;
endinterface
module slave(interface bus);
endmodule
module sub(input a, output b);
endmodule
module top;
  bif B1();
  bif B2();
  slave D1(.bus(B1));
  sub u(.a(1'b0), .b(y));
  slave D2(.bus(B2));
endmodule
