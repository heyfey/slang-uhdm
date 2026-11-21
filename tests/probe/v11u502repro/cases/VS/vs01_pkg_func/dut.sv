// v11u502 VS: a paren-less package function with an initialised scalar and a queue local.
package p;
  function automatic int f;
    int base = 10;
    int q [$];
    q.push_back(base);
    return q[0];
  endfunction
endpackage
module top;
  int r;
  initial r = p::f();
endmodule
