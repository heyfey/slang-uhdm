module top #(parameter int N = 2) (output logic [7:0] o);
  localparam logic [7:0] D = '0;
  logic [7:0] arr [N];
  always_comb begin
    arr = '{default: D};
    arr[0][0] = 1'b1;
  end
  assign o = arr[0];
endmodule
