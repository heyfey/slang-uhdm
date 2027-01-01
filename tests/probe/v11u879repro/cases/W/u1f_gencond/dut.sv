module top(output logic o);
  parameter P = 'h1f;
  localparam RD = P;
  if (RD > 1) begin : g
    assign o = 1;
  end
endmodule
