module b08_var_targets (input logic clk, output logic [23:0] o);
  logic [1:0][2:0][3:0] v = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  logic [2:0][1:0][3:0] w;
  logic [2:0][1:0][3:0] r;
  localparam logic [1:0][2:0][3:0] LP = '{'{4'h7, 4'h8, 4'h9}, '{4'ha, 4'hb, 4'hc}};
  assign w = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}, '{4'h5, 4'h6}};
  always_ff @(posedge clk) r <= '{'{4'h6, 4'h5}, '{4'h4, 4'h3}, '{4'h2, 4'h1}};
  assign o = v ^ w ^ r ^ LP;
endmodule
