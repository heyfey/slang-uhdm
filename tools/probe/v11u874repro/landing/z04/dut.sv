class gen #(type T = int);
  T item;
  extern function T peek();
  extern function new(T init);
endclass
class user;
  gen #(byte) g;
  function byte look();
    return g.item;
  endfunction
endclass
module top;
  user u;
endmodule
