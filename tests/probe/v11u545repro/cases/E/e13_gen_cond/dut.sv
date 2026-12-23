module top #(parameter int P = 0) (input logic [7:0] x, output logic [7:0] o);
  if ((P != 0) ? 1'b1 : 1'b0) begin : g
    assign o = x;
  end else begin : h
    assign o = 8'h0;
  end
endmodule
