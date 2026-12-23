module top (input logic [31:0] a, input logic [4:0] s, output logic [31:0] o2);
  if (1) begin : gb
    assign o2 = (1 == 1) ? 32'd5 : {24'd0, a[s +: 8]};
  end
endmodule
