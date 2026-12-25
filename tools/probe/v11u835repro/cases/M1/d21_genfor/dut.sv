parameter logic [7:0] P = 8'hA5;
module top(output logic [15:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = P;
  end
endmodule
