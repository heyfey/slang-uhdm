interface intf(input logic a);
endinterface
module top;
  logic a;
  for (genvar k = 0; k < 3; k++) begin : g
    intf i(.*);
  end
endmodule
