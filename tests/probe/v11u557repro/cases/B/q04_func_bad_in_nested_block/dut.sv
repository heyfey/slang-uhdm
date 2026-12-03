package p;
  class c #(type T = int);
    int v;
    function int f(int a);
      T t;
      if (a > 0) begin
        v = t.get();
      end
      return v;
    endfunction
  endclass
endpackage
module top;
endmodule
