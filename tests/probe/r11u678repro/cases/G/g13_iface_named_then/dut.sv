interface I (input logic a);
  logic r;
  if (1) begin : t_then
    if (1) begin : t_then_c
      assign r = a;
    end
  end
endinterface
module top (input logic a, output logic r);
  I u (a);
  assign r = u.r;
endmodule
