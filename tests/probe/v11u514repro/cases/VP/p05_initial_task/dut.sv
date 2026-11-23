package p;
  task automatic t(output int x);
    x = 3;
  endtask
endpackage
module top;
  import p::*;
  int v;
  if (1) begin : g
    initial t(v);
  end
endmodule
