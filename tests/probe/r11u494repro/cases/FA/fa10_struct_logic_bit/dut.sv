module dut(input int a, output int y);
  typedef struct packed { logic [3:0] p; logic [3:0] q; } s_t;
  function automatic int f(int x);
    s_t st;
    logic [7:0] lv;
    bit b;
    integer ig;
    bit [3:0] arr [2];
    st = x;
    lv = st;
    b = lv[0];
    ig = b;
    arr[0] = ig;
    return arr[0];
  endfunction
  assign y = f(a);
endmodule
