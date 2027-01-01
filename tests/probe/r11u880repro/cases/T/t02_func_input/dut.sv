typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  function f;
    input T e;
    f = e.y;
  endfunction
endmodule
