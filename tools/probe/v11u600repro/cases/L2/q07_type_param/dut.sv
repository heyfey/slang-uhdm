interface bif #(parameter type T = logic [3:0]);
  T d;
  modport m(input d);
endinterface
module s(bif bus);
endmodule
module top;
  bif #(.T(logic [5:0])) M();
  bif #(.T(logic [7:0])) N();
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
