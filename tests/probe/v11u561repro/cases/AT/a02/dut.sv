// function local variable initializer and a task body assignment
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  function automatic int rd(int k);
    B o = C::new(k);
    return o.s;
  endfunction
  task automatic tk(output B q, input int k);
    q = C::new(k * 2);
  endtask
  B h;
  initial begin tk(h, 3); $display(rd(5), h.s); end
endmodule
