module dut (output logic [31:0] w);
  child3 c (.w(w));
endmodule
module child3 #(parameter int W = 6) (output logic [31:0] w);
  typedef logic [W-1:0] l_t;
  localparam type T = l_t;
  assign w = $bits(T);
endmodule
