module top(output logic o);
  parameter real P = 2.5;
  localparam real RD = P;
  if (RD > 1) begin : g
    assign o = 1;
  end
endmodule
