typedef logic [3:0] nib_t;
module top(input logic [3:0] d, output logic [7:0] o);
  if (1) begin : g
    nib_t [1:0] w [2];
    assign w[0] = {d, ~d};
    assign w[1] = {~d, d};
    assign o = w[d[0]];
  end
endmodule
