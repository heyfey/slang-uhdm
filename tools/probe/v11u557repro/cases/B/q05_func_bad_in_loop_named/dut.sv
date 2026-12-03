package p;
  class c #(type T = int);
    int q[$];
    function void f();
      T t;
      for (int i = 0; i < 2; i++) begin : lp
        q.push_back(t.n);
      end
      q.delete();
    endfunction
  endclass
endpackage
module top;
endmodule
