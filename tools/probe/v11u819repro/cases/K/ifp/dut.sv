interface bi #(parameter int N = 2) ();
  logic [7:0] mem [(3'd1 << 2)];
endinterface
module top (output logic o);
  bi b ();
  assign o = 1'b0;
endmodule
