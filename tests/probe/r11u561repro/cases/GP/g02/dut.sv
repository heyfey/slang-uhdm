// C#(4)::new in an interface
class B; int s = 2; endclass
class C #(int T = 1) extends B; function new(int v); s = T + v; endfunction endclass
interface ifc;
  B o;
  initial begin
    o = C#(4)::new(1);
    $display(o.s);
  end
endinterface
module top();
  ifc u();
endmodule
