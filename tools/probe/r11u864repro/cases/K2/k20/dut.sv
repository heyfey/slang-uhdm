interface intf(input logic a);
endinterface
module top;
  logic [1:0] a;
  intf ia [1:0] (.a(a[1:0]));
endmodule
