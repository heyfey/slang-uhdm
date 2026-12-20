package pk;
  class a;
    typedef bit e_t[string];
  endclass
  class b extends a;
  endclass
  class c extends b;
    int n;
    extern function void g();
  endclass
  function void c::g();
    e_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
