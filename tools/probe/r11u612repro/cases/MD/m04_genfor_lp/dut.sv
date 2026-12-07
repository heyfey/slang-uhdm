module top(output logic [1:0][2:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam bit [1:0][2:0] P = {3'b011, 3'b101};
    assign o[i] = P[i];
  end
endmodule
