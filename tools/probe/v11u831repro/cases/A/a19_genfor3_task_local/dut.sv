class D;
  D next;
endclass

class W #(type T = int);
  D d;
  T v;
endclass

module top(output int o);
  for (genvar i = 0; i < 3; i++) begin : g
    task automatic t();
      W #(int) w;
    endtask
  end
  assign o = 1;
endmodule
