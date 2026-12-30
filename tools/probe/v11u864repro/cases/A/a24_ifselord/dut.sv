interface intf(input logic a);
endinterface
module top;
  logic [3:0] a;
  intf ia [1:0] (a[1:0]);
endmodule
