interface bus_if #(parameter int P = 4);
  logic [15:0] d;
endinterface
module rd (bus_if s, input logic clk, output logic [7:0] o);
  logic [s.P-1:0] x;
  always_ff @(posedge clk) x <= s.d[s.P-1:0];
  if (s.P >= 4) begin : g
    assign o = {4'b0, x};
  end
endmodule
module top (input logic clk, output logic [7:0] o);
  bus_if b ();
  rd u (.s(b), .clk(clk), .o(o));
endmodule
