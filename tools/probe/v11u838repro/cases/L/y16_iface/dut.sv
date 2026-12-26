interface ifc;
  localparam [7:0] p = 5;
  logic [31:0] w;
  assign w = p;
endinterface
module top(output logic [31:0] o);
  ifc i();
  assign o = i.w;
endmodule
