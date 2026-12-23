module m #(parameter A = 1, int B = 2) (output logic [31:0] o);
  localparam C = 3;
  parameter D = 4;
  assign o = A + B + C + D;
endmodule
module dut (output logic [31:0] o);
  m u (.o(o));
endmodule
