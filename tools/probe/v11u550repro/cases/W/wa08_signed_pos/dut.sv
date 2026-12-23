// v11u550 W/wa08_signed_pos
module dut(output logic [63:0] o);
  localparam int BS = 512;
  localparam longint C = 64'(BS);
  localparam longint D = 64'(BS) * 2;
  assign o = C + D;
endmodule
