class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

module top(output int o);
  if (1) begin : g
    initial begin
      W #(int) w;
      o = 1;
    end
  end
endmodule
