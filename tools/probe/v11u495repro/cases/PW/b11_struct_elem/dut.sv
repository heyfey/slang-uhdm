module b11_struct_elem (output logic [23:0] o);
  typedef struct packed { logic [3:0] a; logic [7:0] b; } s_t;
  parameter s_t [1:0] P = '{'{4'h1, 8'h23}, '{4'h4, 8'h56}};
  typedef logic [2:0][3:0] row_t;
  parameter row_t [1:0] R = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}};
  assign o = P ^ R;
endmodule
