module m #(parameter int unsigned D = 128) (output logic [31:0] o);
  localparam bit [D-1:0] P = D'(1'b1) << 7;
  assign o = D;
endmodule
module top (output logic [31:0] o);
  if (1) begin : g
    m u (.o(o));
  end
endmodule
