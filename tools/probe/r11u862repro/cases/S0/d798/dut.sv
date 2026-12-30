interface intf(input bit [4:0] a);
endinterface
module top;
logic [4:0] a;
intf intf_i(.*);
endmodule
