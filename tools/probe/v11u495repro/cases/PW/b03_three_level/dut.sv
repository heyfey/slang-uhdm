module b03_three_level ();
  parameter logic [1:0][2:0][1:0][3:0] A = '{
    '{'{4'h1, 4'h2}, '{4'h3, 4'h4}, '{4'h5, 4'h6}},
    '{'{4'h7, 4'h8}, '{4'h9, 4'ha}, '{4'hb, 4'hc}}};
  parameter bit [2:0][1:0][1:0][1:0] B = '{
    '{'{2'd1, 2'd2}, '{2'd3, 2'd0}},
    '{'{2'd1, 2'd1}, '{2'd2, 2'd2}},
    '{'{2'd3, 2'd3}, '{2'd0, 2'd1}}};
  logic [47:0] o;
  assign o = A ^ B;
endmodule
