module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'hA5;
  logic [7:0] arr [2];
  always_comb begin
    arr = '{default: D};
    arr[0][0] = 1'b1;
  end
  assign o = arr[1];
endmodule
