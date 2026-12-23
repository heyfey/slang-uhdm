// pass 789 grid D: an unpacked array of `int`, `$high(d, 2)` (the int's implicit packed range)
module dut (input int d [5], output logic [7:0] o);
  wire [7:0] w = $high(d, 2);
  assign o = w;
endmodule
