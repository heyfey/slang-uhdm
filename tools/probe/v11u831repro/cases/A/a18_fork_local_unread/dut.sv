class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  initial begin
    fork
      begin
        W #(int) w;
      end
    join
    o = 1;
  end
endmodule
