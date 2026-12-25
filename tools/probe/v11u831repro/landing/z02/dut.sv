// a list node extended by a parameterized class; the object sits in an
// interface and is read through an interface instance and through a
// generate block's name
class node;
  node next;
  int v;
endclass
class stack #(type T = int) extends node;
  T top_item;
  stack #(T) below;
endclass
class env;
  stack #(byte) s;
endclass
interface bus;
  env e;
  initial e = new;
endinterface
module top(output byte o);
  bus b0();
  for (genvar i = 0; i < 2; i++) begin : g
    env ge;
    initial ge = new;
  end
  initial begin
    o = b0.e.s.top_item;
    if (g[1].ge.s != null) o = g[1].ge.s.top_item;
  end
endmodule
