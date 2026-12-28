// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [7:0] o);
  localparam longint unsigned U = 64'hFFFF_FFFF_FFFF_FFFF;
  logic [7:0] m [U-U+3:0];
  assign o = m[0];
endmodule
