typedef bit [3:0] bn_t;
module top(input logic [3:0] d, output logic [7:0] o);
  if (1) begin : g
    bn_t [1:0] w;
    assign w = {d, ~d};
    assign o = w;
  end
endmodule
