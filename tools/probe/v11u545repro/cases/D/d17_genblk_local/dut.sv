module top (output logic [7:0] o);
  if (1) begin : g
    localparam logic [7:0] D = 8'h31;
    logic [7:0] arr [2];
    always_comb arr = '{default: D};
    assign o = arr[0];
  end
endmodule
