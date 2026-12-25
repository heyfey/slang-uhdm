class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

program top(output int o);
  initial begin
    W #(int) w;
    o = 1;
  end
endprogram
