module wrap (output logic [7:0] w);
  localparam logic [7:0] PA [2] = '{8'h35, 8'h11};
  assign w = PA[0][3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
