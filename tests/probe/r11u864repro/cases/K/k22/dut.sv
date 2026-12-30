interface intf(input logic a);
endinterface
module top;
  logic [1:0] a;
  for (genvar g = 0; g < 3; g++) begin : G
    intf ia [1:0] (.a);
  end
endmodule
