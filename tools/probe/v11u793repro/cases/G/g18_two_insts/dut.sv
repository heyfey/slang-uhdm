class nd #(type T = int);
  nd #(T) nxt;
endclass
module sub #(parameter int W = 1);
  nd #(logic [W-1:0]) n;
endmodule
module top;
  sub #(2) a();
  sub #(3) b();
endmodule
