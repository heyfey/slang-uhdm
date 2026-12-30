interface intf(input logic a);
endinterface
module top;
  logic a;
  intf ia [1:0] (a);
endmodule
