module sub(input logic [7:0] d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{0: 8'h01, default: 8'h00}), .o(o));
endmodule
