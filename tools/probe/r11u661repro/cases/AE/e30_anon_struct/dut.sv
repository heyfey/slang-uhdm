module top(input logic c, output logic o);
  if (1) begin : g
    struct packed {logic a; logic b;} s;
    assign s = {c, c};
    assign o = s.a;
  end
endmodule
