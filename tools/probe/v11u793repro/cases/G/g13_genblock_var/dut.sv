class nd #(type T = int);
  nd #(T) nxt;
endclass
module top;
  if (1) begin : g
    nd #(int) n;
  end
endmodule
