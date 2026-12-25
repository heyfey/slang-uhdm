class D;
  D next;
endclass

class W #(type T = int);
  D d;
  rand T v;
endclass

interface ifc;
  int r;
  task automatic t();
    W #(int) w;
  endtask
  initial begin t(); r = 1; end
endinterface

module top(output int o);
  ifc i();
  assign o = i.r;
endmodule
