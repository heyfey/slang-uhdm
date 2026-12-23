// fork, case, foreach, do-while
class B; int s = 2; endclass
class C extends B; function new(int v); s = v; endfunction endclass
module top();
  B o, p;
  B a[3];
  int k = 1;
  initial begin
    o = C::new(1);
    fork
      p = C::new(2);
    join
    case (k)
      1: o = C::new(3);
      default: o = C::new(4);
    endcase
    foreach (a[i]) a[i] = C::new(i);
    do o = C::new(k); while (k++ < 3);
  end
endmodule
