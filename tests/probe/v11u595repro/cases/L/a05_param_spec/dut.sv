interface class Box #(type T = int);
  pure virtual function T peek();
endclass
class Impl implements Box#(bit);
  virtual function bit peek(); return 0; endfunction
endclass
module top;
  Box#(bit) b;
endmodule
