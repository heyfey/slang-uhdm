interface bus();
  logic a;
endinterface
module sub(bus iface [3:2]);
endmodule
module top();
  bus iface[1:0]();
  sub inst(iface);
endmodule
