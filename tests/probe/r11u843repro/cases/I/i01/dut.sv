interface ifc;
  wire [3:0] w;
  assign w = 6'h2e;
endinterface
module top(output [7:0] o);
  ifc u();
  assign o = u.w;
endmodule
