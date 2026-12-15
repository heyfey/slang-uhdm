module l_bit #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module l_logic #(parameter logic U = 1'b0) (output logic o);
  assign o = U;
endmodule
module l_int #(parameter int U = 0) (output logic o);
  assign o = U[0];
endmodule
module l_untyped #(parameter U = 0) (output logic o);
  assign o = U;
endmodule
module l_vec #(parameter logic [3:0] U = 4'd0) (output logic [3:0] o);
  assign o = U;
endmodule
module l_noread #(parameter bit U = 1'b0) (output logic o);
  assign o = 1'b0;
endmodule
module l_tworead #(parameter bit U = 1'b0) (output logic o, output logic p);
  assign o = U;
  assign p = ~U;
endmodule
module l_always #(parameter bit U = 1'b0) (input logic i, output logic o);
  always_comb o = U ? i : 1'b0;
endmodule
module l_genif #(parameter bit U = 1'b0) (input logic i, output logic o);
  if (U) begin : g_on
    assign o = i;
  end else begin : g_off
    assign o = 1'b0;
  end
endmodule
module l_local #(parameter bit U = 1'b0) (output logic o);
  localparam bit V = U;
  assign o = V;
endmodule
module mid #(parameter int unsigned C = 10) (input logic i, output logic [9:0] o, output logic [3:0] v);
  l_bit     #(.U(C == 10)) a (.o(o[0]));
  l_logic   #(.U(C == 10)) b (.o(o[1]));
  l_int     #(.U(C == 10)) c (.o(o[2]));
  l_untyped #(.U(C == 10)) d (.o(o[3]));
  l_vec     #(.U(C == 10)) e (.o(v));
  l_noread  #(.U(C == 10)) f (.o(o[4]));
  l_tworead #(.U(C == 10)) g (.o(o[5]), .p(o[6]));
  l_always  #(.U(C == 10)) h (.i(i), .o(o[7]));
  l_genif   #(.U(C == 10)) k (.i(i), .o(o[8]));
  l_local   #(.U(C == 10)) n (.o(o[9]));
endmodule
module dut (input logic i, output logic [9:0] o, output logic [3:0] v);
  mid m (.i(i), .o(o), .v(v));
endmodule
