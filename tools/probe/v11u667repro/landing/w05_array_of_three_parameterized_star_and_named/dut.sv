interface ifc #(parameter int W = 4);
  logic [W-1:0] v;
endinterface
module ca(ifc i [3], output logic [2:0] y);
  assign y = {i[2].v[0], i[1].v[0], i[0].v[0]};
endmodule
module top(output logic [2:0] y, output logic [2:0] o);
  ifc #(.W(8)) i [3] ();
  if (1) begin : g
    ca a (.*);
  end
  if (1) begin : h
    ca a (.i(i), .y(o));
  end
endmodule
