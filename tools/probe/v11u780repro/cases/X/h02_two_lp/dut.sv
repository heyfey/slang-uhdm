module top (output logic [31:0] o);
  if (1) begin : gq
    localparam int L1 = 12;
    localparam int L2 = 10;
    logic [31:0] w;
    assign w = L1 ^ L2;
    assign o = w;
  end
endmodule
