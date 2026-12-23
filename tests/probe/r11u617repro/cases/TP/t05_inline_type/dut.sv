module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  localparam int TW = 44;
  child #(.T(logic [TW-1:0])) c (.w(w));
endmodule
