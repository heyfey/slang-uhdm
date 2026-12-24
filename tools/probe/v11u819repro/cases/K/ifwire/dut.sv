interface bi ();
  logic [7:0] mem [(3'd1 + 3'd2)];
endinterface
module top (output logic o);
  bi b ();
  assign o = 1'b0;
endmodule
