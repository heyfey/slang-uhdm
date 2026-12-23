package lib;
  class box #(type T = int);
    T items[$];
    function T at(int i); return items[i]; endfunction
    function T mix(int i, int j); return items[i] + items[j]; endfunction
    function void put(T v); items.push_back(v); endfunction
    static function int ident(int i); return i; endfunction
  endclass
  class user;
    box#(int) own;
    extern function int sum(int n);
    extern function int grid();
    function int in_body();
      box#(int) b;
      int r;
      for (int i = 0; i < 2; i++) r = b.at(i);
      return r;
    endfunction
  endclass
  function int user::sum(int n);
    box#(int) b;
    int r;
    int plain_local;
    plain_local = 1;
    for (int i = 0; i < n; i++) begin
      r += b.at(i);
      r += b.at(i + 1);
      r += b.mix(i, plain_local);
      r += b.mix(plain_local, i);
      r += own.at(i);
      r += this.own.at(i);
      r += box#(int)::ident(i);
      b.put(i);
      b.items.push_back(i);
    end
    foreach (b.items[k]) r += b.at(k);
    r += b.at(plain_local);
    r += b.at(n);
    return r;
  endfunction
  function int user::grid();
    box#(int) b;
    int r;
    for (int i = 0; i < 2; i++)
      for (int j = 0, m = 1; j < 2; j++) begin
        r += b.mix(i, j);
        r += b.at(m);
      end
    return r;
  endfunction
endpackage
package ext;
  import lib::*;
  class derived extends user; endclass
endpackage
module dut; endmodule
