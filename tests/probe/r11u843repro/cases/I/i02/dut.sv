interface ifc;
  wire [15:0] w;
  assign w = "A";
endinterface
module top(output [15:0] o);
  ifc u();
  assign o = u.w;
endmodule
