interface intf(input logic a, input logic c, input logic d);
endinterface
module top;
  logic [1:0] a;
  logic [1:0] c;
  logic [1:0] d;
  intf ia [1:0] (.c(c), .*, .a);
endmodule
