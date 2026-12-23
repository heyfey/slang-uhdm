interface bus_if #(parameter int P = 4);
  logic [15:0] d;
endinterface
module rd (bus_if s, output logic [7:0] o);
  if (s.P > 2) begin : g
    assign o = s.d[7:0];
  end
endmodule
module mid (output logic [7:0] o);
  bus_if b ();
  rd u (.s(b), .o(o));
endmodule
module top (output logic [7:0] o, output logic [7:0] p);
  mid m (.o(o));
  mid n (.o(p));
endmodule
