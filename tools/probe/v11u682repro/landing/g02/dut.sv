package pk;
  typedef logic [1:0][3:0] pt;
endpackage
typedef logic [1:0][3:0] ut;
module ch #(parameter int W = 4) (input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][W-1:0] t;
  for (genvar x = 0; x < 2; x++) begin : g
    t a [2];
    pk::pt p [2];
    ut u [2];
    assign a[0] = pf[2*W-1:0];
    if (1) begin : inner
      typedef logic [1:0][3:0] lt;
      lt l [2];
      t b [2];
    end
  end
  assign o = g[0].a[0];
endmodule
module top(input logic [7:0] pf, output logic [7:0] o0, output logic [7:0] o1, output logic [7:0] o2);
  ch c0(.pf(pf), .o(o0));
  ch c1(.pf(pf), .o(o1));
  ch #(.W(2)) c2(.pf(pf), .o(o2));
endmodule
