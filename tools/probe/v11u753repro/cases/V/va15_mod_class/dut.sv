module top;
  class node; int id; endclass
  class c;
    typedef bit e_t[node];
    e_t m;
    int k;
    extern function void f();
  endclass
  function void c::f();
    foreach (m[n]) k++;
  endfunction
  c h;
  initial h = new;
endmodule
