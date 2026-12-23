interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  if (sub.P == 4) begin : g
    assign o = sub.d[7:0];
  end
endmodule
module top (output logic [7:0] o, o2);
  bus_if #(.P(4)) b ();
  bus_if #(.P(5)) b2 ();
  child c (.sub(b), .o(o));
  child c2 (.sub(b2), .o(o2));
endmodule
