module top (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    localparam logic [7:0] L = 8'h5a;
    assign o = a & L;
  end
endmodule
