`define DECL(n, w) logic [w``-1:0] n``_r
module top(output logic [7:0] y);
  `DECL(st, 8);
  assign st_r = 8'h5;
  assign y = st_r;
endmodule
