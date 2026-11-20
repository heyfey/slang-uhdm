package p;
  class D; int v; endclass
  function automatic int f(int x);
    int q[$];
    D d;
    int dyn[];
    q.push_back(x);
    d = new;
    return q[0];
  endfunction
endpackage
module dut(input int a, output int y);
  assign y = p::f(a);
endmodule
