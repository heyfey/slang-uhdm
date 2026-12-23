`define BW(V) $bits``(V)
module top(output int y);
  logic [5:0] v;
  assign y = `BW(v);
endmodule
