// C::new as the value of a return
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  function automatic B mk();
    return C::new(11);
  endfunction
  initial $display(mk().s);
endmodule
