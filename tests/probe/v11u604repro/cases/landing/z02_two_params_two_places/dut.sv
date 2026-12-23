interface bus_if #(parameter int P = 4, parameter int Q = 2);
  logic [15:0] d;
endinterface
module rd (bus_if s, output logic [7:0] o);
  logic [s.P-1:0] x;
  if (s.Q == 2) begin : g
    assign o = s.d[7:0];
  end
endmodule
module top (output logic [7:0] o);
  bus_if #(.P(6)) b ();
  rd u (.s(b), .o(o));
endmodule
