interface intf(input logic a);
endinterface
module top;
logic a;
if (1) begin : g
  intf u(.a);
end
endmodule
