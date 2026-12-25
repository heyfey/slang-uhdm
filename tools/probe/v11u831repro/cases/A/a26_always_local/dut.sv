class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

module top(input logic c, output int o);
  always @(posedge c) begin
    W #(int) w;
    o = 1;
  end
endmodule
