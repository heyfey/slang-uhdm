module child #(parameter type T = logic) (input T d, output logic o);
  T r;
  assign r = d;
  always_comb begin
    o = 1'b0;
    foreach (r[i]) o ^= r[i];
  end
endmodule
module dut #(parameter int TW = 5) (input logic [TW-1:0] d, output logic o);
  typedef logic [TW-1:0] tag_t;
  child #(.T(tag_t)) c (.d(d), .o(o));
endmodule
