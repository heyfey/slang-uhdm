module top(input logic [3:0] a, output logic y, output logic z);
  localparam logic [3:0] K = 4'd5;
  always_comb begin
    y = 1'b0;
    if (a matches 4'd3) y = 1'b1;
  end
  assign z = a matches K ? 1'b1 : 1'b0;
endmodule
