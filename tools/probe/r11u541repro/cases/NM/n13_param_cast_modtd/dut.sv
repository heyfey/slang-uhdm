// rank 15 face B: the cast target is a MODULE typedef.
module child #(parameter int unsigned W = 32'd16) (output logic [2:0] o);
  typedef logic [2:0] size_t;
  localparam int unsigned S = size_t'($unsigned($clog2(W/8)));
  assign o = S;
endmodule
module dut (output logic [2:0] o);
  child #(.W(64)) u (.o(o));
endmodule
