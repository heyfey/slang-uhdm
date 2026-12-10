module top(output logic [3:0] o);
  wire enum logic [1:0] {NM0, NM1} [1:0] nw;
  assign o = nw;
endmodule
