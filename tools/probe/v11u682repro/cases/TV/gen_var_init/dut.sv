module top(input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  for (genvar x = 0; x < 1; x++) begin : g
    var t a [2] = '{default: '0};
    assign a[0] = pf;
  end
  assign o = g[0].a[0];
endmodule
