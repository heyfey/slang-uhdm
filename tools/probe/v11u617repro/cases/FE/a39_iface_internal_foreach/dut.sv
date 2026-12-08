interface bus #(parameter int W = 5) (input logic [W-1:0] a);
  logic z;
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endinterface
module top (input logic [5:0] a);
  bus #(.W(6)) bi (.a(a));
endmodule
