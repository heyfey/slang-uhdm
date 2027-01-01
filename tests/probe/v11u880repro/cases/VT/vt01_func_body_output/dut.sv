typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  function void f;
    output T e;
    e = '0;
  endfunction
endmodule
