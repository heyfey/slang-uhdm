interface ifc #(parameter logic [3:0] P = 10/0);
  logic [3:0] x;
  assign x = P;
endinterface
module top(output logic [3:0] o);
  ifc i();
  assign o = i.x;
endmodule
