module top (output logic [31:0] o);
  logic [5:0] v;
  initial o = $size(type(v));
endmodule
