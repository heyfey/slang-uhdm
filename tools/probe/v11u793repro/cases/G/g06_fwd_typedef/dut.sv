typedef class cb;
class ca #(type T = int);
  typedef cb #(T) other_t;
  other_t peer;
endclass
class cb #(type T = int);
  ca #(T) back;
endclass
module top;
  ca #(int) a;
endmodule
