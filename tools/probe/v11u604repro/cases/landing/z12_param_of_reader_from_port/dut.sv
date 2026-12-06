interface bus_if #(parameter int P = 4);
  logic [15:0] d;
endinterface
module rd (bus_if s, output logic [7:0] o);
  localparam int W = s.P + 1;
  logic [W-1:0] x;
  for (genvar i = 0; i < s.P; i++) begin : g
    assign o[i] = s.d[i];
  end
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  rd u (.s(b), .o(o));
endmodule
