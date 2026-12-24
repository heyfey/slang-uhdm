module m #(parameter int unsigned D = 128) (output logic [31:0] o);
  localparam bit [D-1:0] P = D'(1'b1) << 7;
  assign o = D;
endmodule
module mid (output logic [31:0] o);
  m u (.o(o));
endmodule
module top (output logic [31:0] o);
  mid x (.o(o));
endmodule
