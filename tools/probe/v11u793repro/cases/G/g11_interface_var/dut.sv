class nd #(type T = int, int W = 2);
  T v;
  nd #(T, W) nxt;
endclass
interface ifc;
  nd #(int, 4) n;
endinterface
module top;
  ifc i();
endmodule
