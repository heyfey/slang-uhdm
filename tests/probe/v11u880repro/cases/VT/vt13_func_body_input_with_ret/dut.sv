typedef struct packed { logic y; bit x; } T;
module m;
  T v;
  function T f;
    input T e;
    f = e;
  endfunction
endmodule
