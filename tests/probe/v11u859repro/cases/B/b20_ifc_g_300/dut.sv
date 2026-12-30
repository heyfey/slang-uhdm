interface ifc;
  if (1) begin : g
    wire [7:0] w = 300;
  end
endinterface
module top;
  ifc i ();
endmodule
