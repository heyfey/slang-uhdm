module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut (output logic [31:0] w);
  localparam int TW = 4;
  typedef enum logic [TW-1:0] {A, B} e_t;
  child #(.T(e_t)) c (.w(w));
endmodule
