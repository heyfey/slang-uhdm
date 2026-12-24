package pk;
  class c;
    extern function int f();
  endclass
  function int c::f();
    int data [4];
    int s = 0;
    int k;
    foreach (data[k]) s = s + k;
    return s;
  endfunction
endpackage
module top;
  int r;
  initial begin
    pk::c o = new;
    r = o.f();
  end
endmodule
