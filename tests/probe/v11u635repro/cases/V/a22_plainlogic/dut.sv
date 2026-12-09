package p;
logic [4:0] word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  assign o = word;
endmodule
