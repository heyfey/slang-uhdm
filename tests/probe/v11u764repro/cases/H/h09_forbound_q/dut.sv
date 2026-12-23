package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic [15:0] a, output logic [3:0] o);
  always_comb begin
    o = '0;
    for (int k = 0; k < pk::SO; k++) o = o + a[k];
  end
endmodule
