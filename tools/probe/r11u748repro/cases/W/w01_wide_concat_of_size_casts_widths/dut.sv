package p;
  parameter logic [199:0] WideA = {
    96'({80'hA5_0123456789ABCDEF_FE, 16'hDCBA}),
    104'({72'h98_76543210_0F1E2D3C, 32'h4B5A6978})
  };
  parameter logic [127:0] WideB = {
    64'({32'h01234567, 32'h89ABCDEF}),
    64'({48'hFEDC_BA98_7654, 16'h3210})
  };
  parameter logic [129:0] WideC = {
    65'({33'h1_0000_0001, 32'h2}),
    65'({1'b1, 64'h0123_4567_89AB_CDEF})
  };
  parameter logic [71:0] NoCast = {40'hAB_CDEF_0123, 32'h4567_89AB};
  parameter logic [143:0] OneCast = 144'({72'h98_76543210_0F1E2D3C, 72'h11_22334455_66778899});
endpackage
module leaf import p::*; #(parameter logic [199:0] D = '0) (output logic [7:0] o);
  assign o = D[7:0] ^ WideB[7:0] ^ WideC[7:0] ^ NoCast[7:0] ^ OneCast[7:0];
endmodule
module top import p::*; (output logic [7:0] o0, output logic [7:0] o1);
  leaf #(.D(WideA)) u0 (.o(o0));
  leaf u1 (.o(o1));
endmodule
