package p;
class c #(int N = 2);
  int r;
  virtual function int f(int j, int k);
    for (int i = 0; i < N; i++) begin int cur; cur++; end
    return 0;
  endfunction
endclass
endpackage
module top;
  p::c #(3) o;
endmodule
