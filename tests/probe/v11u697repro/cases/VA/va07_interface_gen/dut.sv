interface ifc (input logic [3:0] x);
  logic [3:0] y [2];
  if (1) begin : gg
    wire [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y = arr;
  end
endinterface
module top (input logic [3:0] x, output logic [3:0] o);
  ifc i (.x(x));
  assign o = i.y[0];
endmodule
