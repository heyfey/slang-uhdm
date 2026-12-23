// the class name written by a macro, the call written in the source
`define CLS C
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  B o;
  initial begin
    o = `CLS::new(4);
    $display(o.s);
  end
endmodule
