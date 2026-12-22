// pass 784 grid Q: the queried name an unpacked parameter (not claimed)
module dut (output logic [7:0] o);
  localparam logic [3:0] P [5] = '{1, 2, 3, 4, 5};
  wire [7:0] w = $high(P);
  assign o = w;
endmodule
