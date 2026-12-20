interface types_if;
  logic [3:0] v;
endinterface
interface ifc(types_if t);
  logic [3:0] d;
endinterface
module c(output logic [3:0] q);
  assign q = 4'd1;
endmodule
module m(ifc p, output logic [3:0] o);
  logic [3:0] w;
  c u(.q(w));
  assign o = p.d ^ w;
endmodule
module top #(parameter bit E = 0)(output logic [3:0] o);
  types_if ti();
  ifc i(ti);
  if (E) begin : g
    m um(.p(i), .o(o));
  end
  else begin : h
    assign o = 4'd0;
  end
endmodule
