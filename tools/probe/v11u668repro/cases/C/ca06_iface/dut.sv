interface ifc #(parameter int N = 4)(input logic [7:0] a);
  logic [3:0] y;
  if (1) begin : g
    assign y = (N)'(a);
  end
endinterface
module top(input logic [7:0] a, output logic [3:0] y);
  ifc u(.a(a));
  assign y = u.y;
endmodule
