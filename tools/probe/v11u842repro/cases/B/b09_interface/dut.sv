interface ifc #(parameter M = {4{1'b0}}) ();
  logic [3:0] v;
  assign v = M;
endinterface
module top(output [3:0] o);
  ifc #(.M(4'b0110)) i ();
  assign o = i.v;
endmodule
