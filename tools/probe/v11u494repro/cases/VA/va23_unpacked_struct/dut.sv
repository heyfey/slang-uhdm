module dut(input int a, output int y);
  typedef struct { int a; int b; } us_t;
  function automatic int f(int x);
    us_t s;
    struct { int c; } an;
    begin
      us_t sb;
      sb.a = x;
      s = sb;
    end
    an.c = s.a;
    return an.c;
  endfunction
  assign y = f(a);
endmodule
