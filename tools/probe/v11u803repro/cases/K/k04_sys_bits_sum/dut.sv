`define BW(V) $bits``(V) + 1
module top(output int y);
  logic [5:0] v;
  assign y = `BW(v);
endmodule
