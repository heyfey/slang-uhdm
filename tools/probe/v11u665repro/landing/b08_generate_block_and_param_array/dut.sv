module top #(parameter int PA [3:1] = '{1, 2, 3})(output logic o);
  logic [3:0] a [5:2];
  if (1) begin : g
    logic [$high(a):$low(a)] x;
    logic [$high(PA):0] y;
  end
  logic [$high(PA)-$low(PA):0] z;
  assign o = 1'b0;
endmodule
