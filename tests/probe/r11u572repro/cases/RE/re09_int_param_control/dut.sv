// control: an integral parameter read whole keeps the existing resize
module dut (output logic [7:0] o);
  localparam logic [15:0] P = 16'h1234;
  assign o = P;
endmodule
