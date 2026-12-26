module top(output logic [31:0] o);
  class C;
    localparam [7:0] p = 5;
  endclass
  assign o = C::p;
endmodule
