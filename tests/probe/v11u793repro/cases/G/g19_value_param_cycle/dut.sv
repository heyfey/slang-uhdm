class nd #(int N = 2);
  bit [N-1:0] v;
  nd #(N) nxt;
endclass
module top;
  nd #(5) n;
endmodule
