typedef logic signed [3:0] sn_t;
module top(input logic [3:0] d, output logic [7:0] o);
  if (1) begin : g
    sn_t [1:0] w;
    assign w = {d, ~d};
    assign o = w;
  end
endmodule
