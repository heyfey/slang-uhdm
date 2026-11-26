module top #(parameter int P = 1) (output logic [7:0] o);
  localparam logic [7:0] D = 8'h21;
  if (P == 1) begin : g
    logic [7:0] arr [2];
    always_comb arr = '{default: D};
    assign o = arr[0];
  end
endmodule
