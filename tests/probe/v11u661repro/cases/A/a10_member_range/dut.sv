module top(input logic k, output logic [1:0] z);
  if (1) begin : blk
    enum logic [1:0] {S[3]} p;
    assign p = k ? S2 : S0;
    assign z = p;
  end
endmodule
