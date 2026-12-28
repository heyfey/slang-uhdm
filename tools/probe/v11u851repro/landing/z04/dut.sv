module sub #(parameter int N = 4) (input logic [N-1:0] i, output logic [7:0] o);
  localparam int L = $countones(N) + N;
  assign o = L;
endmodule
module top (input logic clk, a, b, input logic [3:0] i, output logic [7:0] o);
  sub #(.N($countones(4'hF))) u (.i(i), .o(o));
  generate if (1) begin : g
    property p;
      @(posedge clk) a |-> first_match(b ##[1:2] a);
    endproperty
    assert property (p);
  end endgenerate
endmodule
