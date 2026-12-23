module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa, output wire [7:0] wb,
                                  output wire [7:0] wc, output wire [7:0] wd);
  assign #(D + 1) wa = $bits(8'h1);
  assign #(1, 2) wb = $bits(8'h1);
  assign #2 wc = $signed(x);
  wire [7:0] n0 = $bits(8'h1);
  wire [7:0] #3 n1 = $bits(4'h1);
  wire [7:0] n2 = $bits('1);
  assign wd = n0 + n1 + n2;
endmodule
module top(input logic [7:0] x, output wire [7:0] a [3], output wire [7:0] b [3],
           output wire [7:0] cc [3], output wire [7:0] d [3]);
  for (genvar k = 0; k < 2; k++) begin : g
    c #(.D(k + 1)) u(.x(x), .wa(a[k]), .wb(b[k]), .wc(cc[k]), .wd(d[k]));
  end
  c u2(.x(x), .wa(a[2]), .wb(b[2]), .wc(cc[2]), .wd(d[2]));
endmodule
