interface ifc #(parameter int W = 8);
  localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
  logic [7:0] v;
  assign v = RC[1];
endinterface
module top(output logic [7:0] o);
  ifc i();
  assign o = i.v;
endmodule
