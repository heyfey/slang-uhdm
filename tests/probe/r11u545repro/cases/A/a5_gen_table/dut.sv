module top (input logic [1:0] sel, output logic [31:0] o_const);
  if (1) begin : g
    localparam logic [31:0] T [4] = '{32'h1100_0011, 32'h2200_0022, 32'h3300_0033, 32'h4400_0044};
    assign o_const = T[2];
  end
endmodule
