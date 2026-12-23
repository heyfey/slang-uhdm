typedef logic [1:0] tw_t;
module top(input logic [3:0] d, output logic [11:0] o);
  if (1) begin : g
    tw_t [1:0][2:0] m;
    assign m[0] = {d[1:0], d[3:2], d[1:0]};
    assign m[1] = ~m[0];
    assign o = m;
  end
endmodule
