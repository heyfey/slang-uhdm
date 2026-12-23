// untyped new(8) as a module-level variable initializer (control of g09)
class B; int s = 2; function new(int v); s = v; endfunction endclass
module top();
  B o = new(8);
  initial $display(o.s);
endmodule
