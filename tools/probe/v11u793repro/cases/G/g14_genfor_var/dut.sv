class nd #(type T = int);
  nd #(T) nxt;
endclass
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    nd #(int) n;
  end
endmodule
