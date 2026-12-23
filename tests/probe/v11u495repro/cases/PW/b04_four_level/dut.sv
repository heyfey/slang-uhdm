module b04_four_level ();
  parameter logic [1:0][1:0][1:0][1:0][2:0] A = '{
    '{'{'{3'd1, 3'd2}, '{3'd3, 3'd4}}, '{'{3'd5, 3'd6}, '{3'd7, 3'd0}}},
    '{'{'{3'd1, 3'd1}, '{3'd2, 3'd2}}, '{'{3'd3, 3'd3}, '{3'd4, 3'd4}}}};
  logic [47:0] o;
  assign o = A;
endmodule
