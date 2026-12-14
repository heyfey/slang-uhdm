module leaf #(parameter logic [1:0][63:0] P = '0) (output logic [127:0] o);
  assign o = P;
endmodule
module top (output logic [127:0] o);
  localparam logic [1:0][63:0] T = {64'hFEDC_BA98_7654_3210, 64'h0123_4567_89AB_CDEF};
  leaf #(.P(T)) u (.o(o));
endmodule
