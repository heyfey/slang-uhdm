module top #(parameter integer N = 2) (output logic [7:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam integer NB = N == 1 ? 0 : $clog2(N)-1;
    wire [7:0] w;
    assign w = NB;
  end
  assign o = g[0].w;
endmodule
