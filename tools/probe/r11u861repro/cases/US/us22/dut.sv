class C;
  int m;
  function void f();
    $my_t(m);
  endfunction
endclass
module top;
  C c;
  initial begin
    c = new;
    c.f();
  end
endmodule
