class k;
  int a;
  function int f(); return (a += 4); endfunction
endclass
module top();
  k o = new;
endmodule
