interface ifc #(parameter A = 8'd3);
  localparam P = A << 4;
endinterface
module top;
  ifc #(.A(4'd3)) i();
endmodule
