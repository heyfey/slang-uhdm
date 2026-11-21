// v11u502 VA: a non-ANSI function with an unpacked struct local and an array of unpacked structs.
module top;
  typedef struct { int a; int b; } us_t;
  function int f;
    input int x;
    us_t u;
    us_t ua [2];
    begin
      u.a = x; ua[1].b = u.a + 1;
      f = ua[1].b;
    end
  endfunction
  int r;
  initial r = f(2);
endmodule
