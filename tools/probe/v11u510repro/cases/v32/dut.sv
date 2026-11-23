class C #(type T = logic [3:0]);
  T [1:0] x;
endclass
module top(output logic [7:0] q);
  C #() c;
  initial begin c = new; q = c.x; end
endmodule
