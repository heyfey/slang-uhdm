class P #(type T = int, int N = 2);
  T v[N];
  extern task fill(T a);
  extern function T get(int i);
endclass
task P::fill(T a); foreach (v[i]) v[i] = a; endtask
function P::T P::get(int i); return v[i]; endfunction
module top;
  P #(byte, 3) p;
  byte b;
  initial begin p = new; p.fill(1); b = p.get(0); end
endmodule
