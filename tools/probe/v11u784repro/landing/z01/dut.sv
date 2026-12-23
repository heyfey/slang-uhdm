package p;
  function automatic int f(int a);
    $display("f %0d", a);
    return a;
  endfunction
  function automatic int g(int a);
    $write("g");
    $info("g %0d", a);
    return a;
  endfunction
  function automatic int e(int a);
    $error("e");
    return a;
  endfunction
  function automatic int w(int a);
    $warning("w");
    return a + 1;
  endfunction
  class C;
    int v;
    int q[2];
    extern function int m1();
    extern function int m2(int k);
    extern function int m3();
    extern function int m4();
    extern function int m5();
    function int in_body();
      return f(v);
    endfunction
  endclass
  function int C::m1();
    return f(v);
  endfunction
  function int C::m2(int k);
    return g(k);
  endfunction
  function int C::m3();
    return e(v);
  endfunction
  function int C::m4();
    return w(v);
  endfunction
  function int C::m5();
    return f(q[1]);
  endfunction
endpackage
package s;
  import p::*;
  int z;
endpackage
module top(input logic [7:0] a, output logic [7:0] o, output logic [7:0] o2);
  import s::*;
  function automatic logic [7:0] loopf(logic [7:0] x);
    logic [7:0] acc;
    acc = 0;
    for (int i = 0; i < 2; i++) begin
      $display("i %0d", i);
      acc = acc + x;
    end
    return acc;
  endfunction
  function automatic logic [7:0] stopf(logic [7:0] x);
    $finish;
    return x;
  endfunction
  assign o = loopf(8'd3);
  assign o2 = stopf(8'd4) ^ a;
endmodule
