module top(input logic [3:0] arr [4], output logic [3:0] a, output logic [3:0] b, output logic [3:0] c, output logic [3:0] d);
  always_comb begin
    a = arr.sum() with (item.index[0] ? item : 4'h0);
    b = arr.and() with (item | {4{item.index[1]}});
    c = arr.or() with (item & {2'b00, item.index[1:0]});
    d = arr.product() with (item.index[0 +: 2] == 2'd1 ? item : 4'h1);
  end
endmodule
