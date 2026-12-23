module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    logic [3:0] v;
    assign v = i[3:0];
    assign o[3:0] = v;
  end
endmodule
