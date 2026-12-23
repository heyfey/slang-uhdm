interface ifc;
  localparam A = 8'd6;
  logic [7:0] v;
  assign v = A ^ 8'd3;
endinterface
module top(output logic [7:0] o);
  ifc i();
  assign o = i.v;
endmodule
