interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o, o2);
  if (1) begin : g
    if (sub.L == 8) begin : h
      assign o = sub.d[7:0];
    end
  end
  logic [sub.L-1:0] y;
  assign y = sub.d[7:0];
  assign o2 = y;
endmodule
module top (output logic [7:0] o, o2);
  bus_if b ();
  child c (.sub(b), .o(o), .o2(o2));
endmodule
