module m1 (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  localparam N = 3;
  if (N > 1) begin : g
    m1 u[N-2:0] (a[N-2:0], y[N-2:0]);
  end
endmodule
