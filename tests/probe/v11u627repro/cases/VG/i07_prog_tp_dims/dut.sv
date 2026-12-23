typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
program prg #(parameter type PT = pkt_s) ();
  PT [1:0] q;
  assign q = '0;
endprogram
module dut (output logic y);
  prg p ();
  assign y = 1'b0;
endmodule
