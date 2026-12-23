package pk;
  class a;
    typedef bit e_t[string];
  endclass
  class c extends a;
    int n;
    extern function void g();
  endclass
  function void c::g();
    a::e_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
