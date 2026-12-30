interface intf(input logic [3:0] a, input logic b);
endinterface
module top;
  logic [3:0] a;
  logic b;
  intf i(
    .*
  );
endmodule
