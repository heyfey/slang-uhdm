package p;
  parameter logic [87:0] X = {80'({48'h0123_4567_89AB, 24'hCDEF01}), 8'h5A};
endpackage
module dut import p::*; (output logic [87:0] o);
  assign o = X;
endmodule
