module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  if (1) begin : g
    assign o = (P != 0) ? x + 8'd1 : 8'h2B;
  end
endmodule
