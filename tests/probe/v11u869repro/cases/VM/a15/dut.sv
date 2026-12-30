class C;
  function int f(int a);
    return a matches 5 ? 0 : 2;
  endfunction
endclass
module top(output int z);
  C c;
  initial begin
    c = new;
    z = c.f(5);
  end
endmodule
