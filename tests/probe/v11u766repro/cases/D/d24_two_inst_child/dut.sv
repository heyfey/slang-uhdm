module cm #(parameter int unsigned P = 0) (input logic tw, output logic o);
  logic w;
  assign w = tw;
  if (1) begin : g_b
    logic u;
    assign u = w & (|P);
    assign o = u;
  end
endmodule
module top (input logic tw, output logic [1:0] o);
  cm #(.P(0)) u0 (.tw(tw), .o(o[0]));
  cm #(.P(3)) u1 (.tw(tw), .o(o[1]));
endmodule
