module top(output logic o);
  parameter P = 8'hA5;
  localparam [63:0] RD = P;
  if (RD > 1) begin : g
    assign o = 1;
  end
endmodule
