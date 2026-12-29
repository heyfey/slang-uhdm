module sub2;
  task k(input int a);
    $display(a);
  endtask
  function void v();
  endfunction
endmodule
module sub;
  task t(input int a, input int b = 2);
    $display(a, b);
  endtask
  function int f(int x);
    return x + 1;
  endfunction
  sub2 w();
endmodule
module top;
  sub u();
  int r;
  initial begin
    u.t(1);
    u.t(.b(3), .a(4));
    u.w.k(5);
    u . w . v ();
    r = u.f(2) + u. f (3);
    fork
      u.t(6);
      u.w.k(7);
    join
  end
  final u.w.v();
endmodule
