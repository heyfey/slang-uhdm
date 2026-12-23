module top(input logic k, output logic [1:0] z);
  if (1) begin : blk
    enum logic signed [1:0] {NEG = -2'sd1, ZER = 2'sd0} p;
    assign p = k ? NEG : ZER;
    assign z = p;
  end
endmodule
