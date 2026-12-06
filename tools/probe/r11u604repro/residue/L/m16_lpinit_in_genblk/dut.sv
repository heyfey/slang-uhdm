interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  if (1) begin : g
    localparam int X = sub.L;
    assign o = X;
  end
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
