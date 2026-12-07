module top(output logic [2:0] o);
  if (1) begin : g
    localparam bit [5:0] P = {3'b011, 3'b101};
    assign o = P[5:3];
  end
endmodule
