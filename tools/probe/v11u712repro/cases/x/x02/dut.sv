package q;
  localparam int P = 5;
  localparam int K = 3;
endpackage
package t;
  localparam int R = 4;
  function int f_ret(); return q::P; endfunction
  function int f_if(input int x);
    if (x > q::K) f_if = q::P; else f_if = x;
  endfunction
  function int f_loop();
    f_loop = 0;
    for (int i = 0; i < q::K; i++) f_loop = f_loop + i;
  endfunction
  function int f_arg(input int x); f_arg = x + 1; endfunction
  function int f_call(); f_call = f_arg(q::P); endfunction
  function int f_local();
    int v;
    v = q::P;
    f_local = v;
  endfunction
  function int f_own(); f_own = R; endfunction
  function int f_ownq(); f_ownq = t::R; endfunction
  function int f_both(); f_both = R + q::K; endfunction
  task automatic tk(output int o); o = q::P; endtask
endpackage
module dut (input int x, output int r, i, l, c, v, o, oq, b, output int k);
  assign r = t::f_ret();
  assign i = t::f_if(x);
  assign l = t::f_loop();
  assign c = t::f_call();
  assign v = t::f_local();
  assign o = t::f_own();
  assign oq = t::f_ownq();
  assign b = t::f_both();
  always_comb t::tk(k);
endmodule
