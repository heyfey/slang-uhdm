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

module chk(output int r);
  initial begin
    W #(int) w;
    r = 1;
  end
endmodule

module top(output int o);
  int r;
  assign o = r;
endmodule

bind top chk c(.r(r));
