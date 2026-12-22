localparam D = 16;
interface ifc;
  if (1) begin : g
    logic [3:0] r[D];
  end
endinterface
module m(input clk);
  ifc i();
endmodule
