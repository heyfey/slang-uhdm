interface bif #(parameter int W = 4);
  logic [W-1:0] d;
  modport m(input d);
endinterface
module s(bif.m bus);
endmodule
module w1;
  bif #(.W(6)) bus();
  s d1(.bus);
endmodule
module w2;
  bif #(.W(8)) bus();
  s d2(.*);
endmodule
module top;
  w1 a();
  w2 b();
endmodule
