interface ifc;
  logic v;
  modport m (input v);
endinterface
module ca(ifc i [2], output logic [1:0] y);
  assign y = {i[1].v, i[0].v};
endmodule
module top(output logic [1:0] o, output logic [1:0] p);
  if (1) begin : g
    ifc u [2] ();
    ca a (.i(u), .y(o));
    if (1) begin : h
      ca b (.i(u), .y(p));
    end
  end
endmodule
