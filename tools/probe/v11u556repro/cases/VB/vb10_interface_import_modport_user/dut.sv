logic [7:0] data;
interface bus;
  logic [7:0] d;
  modport m(output d);
  initial d = data;
endinterface
module drv(bus.m b);
  initial $display(data);
endmodule
module top;
  bus bi();
  drv dr(.b(bi));
endmodule
