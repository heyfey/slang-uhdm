interface intf(input logic a);
endinterface
module top;
  logic a;
  intf ia[2](.*);
endmodule
