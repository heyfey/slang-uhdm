module child #(parameter type T = logic) (output logic [31:0] w);
  assign w = $bits(T);
endmodule
module dut #(parameter int TW = 44) (output logic [31:0] w);
  typedef logic [TW-1:0] tag_t;
  if (TW > 4) begin : g
    child #(.T(tag_t)) c (.w(w));
  end else begin : h
    assign w = '0;
  end
endmodule
