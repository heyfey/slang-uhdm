class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

class S;
  W #(int) w;
endclass

module top(output int o);
  for (genvar i = 0; i < 3; i++) begin : g
    initial begin
      W #(int) w;
      o = i;
    end
  end
endmodule
