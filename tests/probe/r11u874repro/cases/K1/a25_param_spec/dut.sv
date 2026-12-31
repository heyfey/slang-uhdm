// K1: a parameterized class with a bodiless extern prototype, specialized by a module
class c #(int W = 4);
  logic [W-1:0] x;
  extern function logic [W-1:0] f(int a);
endclass
module top;
  c #(8) h;
  if (1) begin : gi
    c #(2) k;
  end
endmodule
