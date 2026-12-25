parameter logic [7:0] P = 8'hA5;
module top(output logic [15:0] o);
  if (P == 8'hA5) begin : g
    assign o = P;
  end
endmodule
