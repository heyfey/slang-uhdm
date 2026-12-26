// § std2023Default833: an unsized decimal literal wider than 32 bits, read at 1800-2017 (the law does not fire).
// Not equal before and after (an exporter difference of its own); with --std=1800-2023 slang widens the literal
// and the database moves further from golden: one reason the reading stays 1800-2017.
module top(output logic [63:0] o);
  localparam P = 12345678901;
  assign o = P;
endmodule
