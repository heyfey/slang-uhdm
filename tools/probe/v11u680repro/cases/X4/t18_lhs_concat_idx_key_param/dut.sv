module top #(parameter K = 1)(output logic [7:0] o);
  logic [7:0] m [0:1];
  assign m = '{K: 8'h26, default: 8'h27};
  assign o = m[0];
endmodule
